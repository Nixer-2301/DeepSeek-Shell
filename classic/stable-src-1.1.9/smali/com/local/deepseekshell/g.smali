.class final Lcom/local/deepseekshell/g;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field static final d:I = 0xa00000

.field static final e:I = 0x30d40

.field static final f:I = 0x5

.field static final g:I = 0x1400000


# instance fields
.field private final a:Lcom/local/deepseekshell/n1;

.field private final b:Ljava/util/concurrent/ExecutorService;

.field private final c:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/local/deepseekshell/n1;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lcom/local/deepseekshell/g;->b:Ljava/util/concurrent/ExecutorService;

    .line 9
    .line 10
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iput-object v0, p0, Lcom/local/deepseekshell/g;->c:Ljava/util/Set;

    .line 15
    .line 16
    iput-object p2, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 17
    .line 18
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    sput-object p0, Lcom/tom_roush/pdfbox/android/PDFBoxResourceLoader;->a:Landroid/content/res/AssetManager;

    .line 31
    .line 32
    return-void
.end method

.method public static synthetic a(Lcom/local/deepseekshell/g;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/g;->m(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private b([B)Landroid/graphics/Bitmap;
    .locals 11

    .line 1
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 8
    .line 9
    array-length v1, p1

    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-static {p1, v2, v1, p0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 12
    .line 13
    .line 14
    iget v1, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    if-lt v1, v0, :cond_4

    .line 18
    .line 19
    iget v1, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 20
    .line 21
    if-lt v1, v0, :cond_4

    .line 22
    .line 23
    :goto_0
    iget v1, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 24
    .line 25
    iget v4, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 26
    .line 27
    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    div-int/2addr v1, v0

    .line 32
    const/16 v4, 0x800

    .line 33
    .line 34
    if-le v1, v4, :cond_0

    .line 35
    .line 36
    mul-int/lit8 v0, v0, 0x2

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    iput-boolean v2, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 40
    .line 41
    iput v0, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 42
    .line 43
    array-length v0, p1

    .line 44
    invoke-static {p1, v2, v0, p0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 45
    .line 46
    .line 47
    move-result-object v4

    .line 48
    if-eqz v4, :cond_3

    .line 49
    .line 50
    :try_start_0
    new-instance p0, Lwt;

    .line 51
    .line 52
    new-instance v0, Ljava/io/ByteArrayInputStream;

    .line 53
    .line 54
    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 55
    .line 56
    .line 57
    invoke-direct {p0, v0}, Lwt;-><init>(Ljava/io/ByteArrayInputStream;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0}, Lwt;->c()I

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    new-instance v9, Landroid/graphics/Matrix;

    .line 65
    .line 66
    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 67
    .line 68
    .line 69
    const/high16 p1, 0x42b40000    # 90.0f

    .line 70
    .line 71
    const/high16 v0, -0x3d4c0000    # -90.0f

    .line 72
    .line 73
    const/high16 v1, 0x3f800000    # 1.0f

    .line 74
    .line 75
    const/high16 v2, -0x40800000    # -1.0f

    .line 76
    .line 77
    packed-switch p0, :pswitch_data_0

    .line 78
    .line 79
    .line 80
    goto :goto_2

    .line 81
    :pswitch_0
    invoke-virtual {v9, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 82
    .line 83
    .line 84
    goto :goto_2

    .line 85
    :pswitch_1
    invoke-virtual {v9, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 86
    .line 87
    .line 88
    :goto_1
    invoke-virtual {v9, v2, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 89
    .line 90
    .line 91
    goto :goto_2

    .line 92
    :pswitch_2
    invoke-virtual {v9, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 93
    .line 94
    .line 95
    goto :goto_2

    .line 96
    :pswitch_3
    invoke-virtual {v9, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 97
    .line 98
    .line 99
    goto :goto_1

    .line 100
    :pswitch_4
    invoke-virtual {v9, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 101
    .line 102
    .line 103
    goto :goto_2

    .line 104
    :pswitch_5
    const/high16 p0, 0x43340000    # 180.0f

    .line 105
    .line 106
    invoke-virtual {v9, p0}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 107
    .line 108
    .line 109
    goto :goto_2

    .line 110
    :pswitch_6
    invoke-virtual {v9, v2, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 111
    .line 112
    .line 113
    :goto_2
    invoke-virtual {v9}, Landroid/graphics/Matrix;->isIdentity()Z

    .line 114
    .line 115
    .line 116
    move-result p0

    .line 117
    if-nez p0, :cond_2

    .line 118
    .line 119
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    .line 120
    .line 121
    .line 122
    move-result v7

    .line 123
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    .line 124
    .line 125
    .line 126
    move-result v8

    .line 127
    const/4 v10, 0x1

    .line 128
    const/4 v5, 0x0

    .line 129
    const/4 v6, 0x0

    .line 130
    invoke-static/range {v4 .. v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    if-eq p0, v4, :cond_1

    .line 135
    .line 136
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    .line 138
    .line 139
    :cond_1
    return-object p0

    .line 140
    :catch_0
    :cond_2
    return-object v4

    .line 141
    :cond_3
    const-string p0, "\u65e0\u6cd5\u89e3\u7801\u56fe\u7247"

    .line 142
    .line 143
    :goto_3
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    return-object v3

    .line 147
    :cond_4
    const-string p0, "\u56fe\u7247\u635f\u574f"

    .line 148
    .line 149
    goto :goto_3

    .line 150
    nop

    .line 151
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static e([B)Ljava/lang/String;
    .locals 7

    .line 1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    array-length v1, p0

    .line 4
    const/4 v2, 0x1

    .line 5
    const/4 v3, 0x2

    .line 6
    const/4 v4, 0x0

    .line 7
    const/4 v5, 0x3

    .line 8
    if-lt v1, v5, :cond_0

    .line 9
    .line 10
    aget-byte v1, p0, v4

    .line 11
    .line 12
    const/16 v6, -0x11

    .line 13
    .line 14
    if-ne v1, v6, :cond_0

    .line 15
    .line 16
    aget-byte v1, p0, v2

    .line 17
    .line 18
    const/16 v6, -0x45

    .line 19
    .line 20
    if-ne v1, v6, :cond_0

    .line 21
    .line 22
    aget-byte v1, p0, v3

    .line 23
    .line 24
    const/16 v6, -0x41

    .line 25
    .line 26
    if-ne v1, v6, :cond_0

    .line 27
    .line 28
    move v3, v5

    .line 29
    goto :goto_0

    .line 30
    :cond_0
    array-length v1, p0

    .line 31
    const/4 v5, -0x2

    .line 32
    const/4 v6, -0x1

    .line 33
    if-lt v1, v3, :cond_1

    .line 34
    .line 35
    aget-byte v1, p0, v4

    .line 36
    .line 37
    if-ne v1, v6, :cond_1

    .line 38
    .line 39
    aget-byte v1, p0, v2

    .line 40
    .line 41
    if-ne v1, v5, :cond_1

    .line 42
    .line 43
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_1
    array-length v1, p0

    .line 47
    if-lt v1, v3, :cond_2

    .line 48
    .line 49
    aget-byte v1, p0, v4

    .line 50
    .line 51
    if-ne v1, v5, :cond_2

    .line 52
    .line 53
    aget-byte v1, p0, v2

    .line 54
    .line 55
    if-ne v1, v6, :cond_2

    .line 56
    .line 57
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_2
    move v3, v4

    .line 61
    :goto_0
    const/4 v1, 0x0

    .line 62
    :try_start_0
    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    sget-object v2, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    .line 67
    .line 68
    invoke-virtual {v0, v2}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-virtual {v0, v2}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    array-length v2, p0

    .line 77
    sub-int/2addr v2, v3

    .line 78
    invoke-static {p0, v3, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    invoke-virtual {v0, p0}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    invoke-virtual {p0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p0
    :try_end_0
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-gez v0, :cond_3

    .line 95
    .line 96
    invoke-static {p0}, Lcom/local/deepseekshell/g;->n(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    return-object p0

    .line 100
    :cond_3
    const-string p0, "\u6587\u4ef6\u5305\u542b\u4e8c\u8fdb\u5236\u5185\u5bb9\uff0c\u65e0\u6cd5\u6309\u6587\u672c\u53d1\u9001"

    .line 101
    .line 102
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    return-object v1

    .line 106
    :catch_0
    const-string p0, "\u6587\u672c\u7f16\u7801\u4e0d\u652f\u6301\uff0c\u8bf7\u4fdd\u5b58\u4e3a UTF-8 \u6216\u5e26\u6807\u8bb0\u7684 UTF-16"

    .line 107
    .line 108
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    return-object v1
.end method

.method private g(Lorg/json/JSONObject;[B)Lorg/json/JSONObject;
    .locals 5

    .line 1
    const-string v0, "data:"

    .line 2
    .line 3
    const-string v1, "is_image"

    .line 4
    .line 5
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const-string v2, "text"

    .line 10
    .line 11
    if-eqz v1, :cond_3

    .line 12
    .line 13
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/g;->b([B)Landroid/graphics/Bitmap;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    :try_start_0
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/g;->p(Landroid/graphics/Bitmap;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    goto :goto_0

    .line 22
    :catchall_0
    move-exception p0

    .line 23
    goto :goto_3

    .line 24
    :catch_0
    :try_start_1
    const-string p0, ""

    .line 25
    .line 26
    :goto_0
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    .line 27
    .line 28
    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->hasAlpha()Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-eqz v1, :cond_0

    .line 36
    .line 37
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_0
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    .line 41
    .line 42
    :goto_1
    const/16 v4, 0x5c

    .line 43
    .line 44
    invoke-virtual {p1, v3, v4, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 45
    .line 46
    .line 47
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    const/high16 v4, 0xa00000

    .line 52
    .line 53
    if-gt v3, v4, :cond_2

    .line 54
    .line 55
    new-instance v3, Lorg/json/JSONObject;

    .line 56
    .line 57
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v3, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    const-string v2, "image"

    .line 65
    .line 66
    new-instance v3, Ljava/lang/StringBuilder;

    .line 67
    .line 68
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    if-eqz v1, :cond_1

    .line 72
    .line 73
    const-string v0, "image/png"

    .line 74
    .line 75
    goto :goto_2

    .line 76
    :cond_1
    const-string v0, "image/jpeg"

    .line 77
    .line 78
    :goto_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    const-string v0, ";base64,"

    .line 82
    .line 83
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    const/4 v0, 0x2

    .line 91
    invoke-static {p2, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p2

    .line 95
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p2

    .line 102
    invoke-virtual {p0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 103
    .line 104
    .line 105
    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 107
    .line 108
    .line 109
    return-object p0

    .line 110
    :cond_2
    :try_start_2
    new-instance p0, Ljava/io/IOException;

    .line 111
    .line 112
    const-string p2, "\u5904\u7406\u540e\u7684\u56fe\u7247\u8fc7\u5927"

    .line 113
    .line 114
    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 118
    :goto_3
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 119
    .line 120
    .line 121
    throw p0

    .line 122
    :cond_3
    const-string v0, "file_name"

    .line 123
    .line 124
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 129
    .line 130
    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    const-string v0, ".pdf"

    .line 135
    .line 136
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 137
    .line 138
    .line 139
    move-result v0

    .line 140
    const/4 v1, 0x0

    .line 141
    if-eqz v0, :cond_4

    .line 142
    .line 143
    invoke-direct {p0, p2}, Lcom/local/deepseekshell/g;->s([B)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    goto :goto_4

    .line 148
    :cond_4
    const-string p0, ".*\\.(docx|xlsx|pptx|odt|ods|odp)$"

    .line 149
    .line 150
    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 151
    .line 152
    .line 153
    move-result p0

    .line 154
    if-eqz p0, :cond_5

    .line 155
    .line 156
    invoke-static {p2, p1}, Lcom/local/deepseekshell/g;->q([BLjava/lang/String;)Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    goto :goto_4

    .line 161
    :cond_5
    invoke-static {p2}, Lcom/local/deepseekshell/g;->e([B)Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    const-string p2, ".rtf"

    .line 166
    .line 167
    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 168
    .line 169
    .line 170
    move-result p1

    .line 171
    if-nez p1, :cond_8

    .line 172
    .line 173
    :goto_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 174
    .line 175
    .line 176
    move-result p1

    .line 177
    const/4 p2, 0x0

    .line 178
    :goto_5
    if-ge p2, p1, :cond_7

    .line 179
    .line 180
    invoke-virtual {p0, p2}, Ljava/lang/String;->codePointAt(I)I

    .line 181
    .line 182
    .line 183
    move-result v0

    .line 184
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(I)Z

    .line 185
    .line 186
    .line 187
    move-result v3

    .line 188
    if-nez v3, :cond_6

    .line 189
    .line 190
    invoke-static {p0}, Lcom/local/deepseekshell/g;->n(Ljava/lang/String;)V

    .line 191
    .line 192
    .line 193
    new-instance p1, Lorg/json/JSONObject;

    .line 194
    .line 195
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 196
    .line 197
    .line 198
    invoke-virtual {p1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 199
    .line 200
    .line 201
    move-result-object p0

    .line 202
    return-object p0

    .line 203
    :cond_6
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    .line 204
    .line 205
    .line 206
    move-result v0

    .line 207
    add-int/2addr p2, v0

    .line 208
    goto :goto_5

    .line 209
    :cond_7
    const-string p0, "\u6587\u4ef6\u4e2d\u6ca1\u6709\u63d0\u53d6\u5230\u53ef\u8bfb\u6b63\u6587"

    .line 210
    .line 211
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    return-object v1

    .line 215
    :cond_8
    const-string p0, "RTF \u8bf7\u53e6\u5b58\u4e3a TXT \u6216 DOCX\uff1b\u4e0d\u4f1a\u628a\u63a7\u5236\u7801\u5f53\u6210\u6b63\u6587\u53d1\u9001"

    .line 216
    .line 217
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 218
    .line 219
    .line 220
    return-object v1
.end method

.method private static i(Ljava/lang/String;)V
    .locals 1

    .line 1
    const-string v0, "[a-f0-9-]{36}"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    const-string p0, "file id"

    .line 11
    .line 12
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method private k(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/g;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {v0, p0}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    new-instance p0, Lorg/json/JSONObject;

    .line 14
    .line 15
    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 16
    .line 17
    .line 18
    return-object p0

    .line 19
    :cond_0
    new-instance p1, Lorg/json/JSONObject;

    .line 20
    .line 21
    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    return-object p1
.end method

.method private l(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "[a-f0-9]{40}"

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const-string p0, "attachments-"

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_0
    const-string p0, "scope"

    .line 17
    .line 18
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method

.method private synthetic m(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 1
    const-string v0, "updated_at"

    .line 2
    .line 3
    const-string v1, "status"

    .line 4
    .line 5
    const-string v2, "attachment-content-"

    .line 6
    .line 7
    const-string v3, "attachment-source-"

    .line 8
    .line 9
    const-wide v4, 0x408f400000000000L    # 1000.0

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 15
    .line 16
    .line 17
    move-result-object v6

    .line 18
    iget-object v7, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 19
    .line 20
    new-instance v8, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    invoke-direct {v8, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    invoke-virtual {v7, v3}, Lcom/local/deepseekshell/n1;->e(Ljava/lang/String;)[B

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    if-eqz v3, :cond_1

    .line 37
    .line 38
    invoke-direct {p0, v6, v3}, Lcom/local/deepseekshell/g;->g(Lorg/json/JSONObject;[B)Lorg/json/JSONObject;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 43
    .line 44
    .line 45
    move-result-object v7

    .line 46
    invoke-virtual {v7}, Ljava/lang/Thread;->isInterrupted()Z

    .line 47
    .line 48
    .line 49
    move-result v7

    .line 50
    if-nez v7, :cond_0

    .line 51
    .line 52
    iget-object v7, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 53
    .line 54
    new-instance v8, Ljava/lang/StringBuilder;

    .line 55
    .line 56
    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v8

    .line 70
    invoke-virtual {v7, v2, v8}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    const-string v2, "SUCCESS"

    .line 74
    .line 75
    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    const-string v7, "token_usage"

    .line 80
    .line 81
    const-string v8, "text"

    .line 82
    .line 83
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 88
    .line 89
    .line 90
    move-result v3

    .line 91
    div-int/lit8 v3, v3, 0x2

    .line 92
    .line 93
    const/4 v8, 0x1

    .line 94
    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    invoke-virtual {v2, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 99
    .line 100
    .line 101
    move-result-object v2

    .line 102
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 103
    .line 104
    .line 105
    move-result-wide v7

    .line 106
    long-to-double v7, v7

    .line 107
    div-double/2addr v7, v4

    .line 108
    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 109
    .line 110
    .line 111
    invoke-direct {p0, p1, v6}, Lcom/local/deepseekshell/g;->t(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    .line 113
    .line 114
    :catch_0
    :goto_0
    iget-object p0, p0, Lcom/local/deepseekshell/g;->c:Ljava/util/Set;

    .line 115
    .line 116
    invoke-interface {p0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :catchall_0
    move-exception p1

    .line 121
    goto :goto_3

    .line 122
    :catch_1
    move-exception v2

    .line 123
    goto :goto_1

    .line 124
    :cond_0
    :try_start_1
    new-instance v2, Ljava/io/InterruptedIOException;

    .line 125
    .line 126
    invoke-direct {v2}, Ljava/io/InterruptedIOException;-><init>()V

    .line 127
    .line 128
    .line 129
    throw v2

    .line 130
    :cond_1
    new-instance v2, Ljava/io/IOException;

    .line 131
    .line 132
    const-string v3, "\u539f\u59cb\u9644\u4ef6\u5df2\u7f3a\u5931"

    .line 133
    .line 134
    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    throw v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 138
    :goto_1
    :try_start_2
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 139
    .line 140
    .line 141
    move-result-object v3

    .line 142
    const-string v6, "FAILED"

    .line 143
    .line 144
    invoke-virtual {v3, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 145
    .line 146
    .line 147
    move-result-object v1

    .line 148
    const-string v6, "error_message"

    .line 149
    .line 150
    instance-of v7, v2, Ljava/io/IOException;

    .line 151
    .line 152
    if-eqz v7, :cond_2

    .line 153
    .line 154
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v2

    .line 158
    goto :goto_2

    .line 159
    :cond_2
    const-string v2, "\u6587\u4ef6\u89e3\u6790\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5\u6216\u6362\u4e00\u79cd\u683c\u5f0f"

    .line 160
    .line 161
    :goto_2
    invoke-virtual {v1, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 162
    .line 163
    .line 164
    move-result-object v1

    .line 165
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 166
    .line 167
    .line 168
    move-result-wide v6

    .line 169
    long-to-double v6, v6

    .line 170
    div-double/2addr v6, v4

    .line 171
    invoke-virtual {v1, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 172
    .line 173
    .line 174
    invoke-direct {p0, p1, v3}, Lcom/local/deepseekshell/g;->t(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 175
    .line 176
    .line 177
    goto :goto_0

    .line 178
    :goto_3
    iget-object p0, p0, Lcom/local/deepseekshell/g;->c:Ljava/util/Set;

    .line 179
    .line 180
    invoke-interface {p0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 181
    .line 182
    .line 183
    throw p1
.end method

.method private static n(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const v0, 0x30d40

    .line 6
    .line 7
    .line 8
    if-gt p0, v0, :cond_0

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string p0, "\u63d0\u53d6\u6b63\u6587\u8d85\u8fc7 20 \u4e07\u5b57\u7b26\uff0c\u8bf7\u62c6\u5206\u6587\u4ef6\uff1b\u672a\u9759\u9ed8\u622a\u65ad"

    .line 12
    .line 13
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method private p(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 4

    .line 1
    new-instance p0, Lmg;

    .line 2
    .line 3
    invoke-direct {p0}, Lmg;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lof0;->c()Lof0;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const-class v1, Luo2;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Lof0;->a(Ljava/lang/Class;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Luo2;

    .line 17
    .line 18
    iget-object v1, v0, Luo2;->a:Lcq2;

    .line 19
    .line 20
    new-instance v2, Lgn2;

    .line 21
    .line 22
    invoke-virtual {v1, p0}, Le0;->f(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    check-cast v1, Lmx0;

    .line 27
    .line 28
    iget-object v0, v0, Luo2;->b:Lpt;

    .line 29
    .line 30
    iget-object v0, v0, Lpt;->a:Lcm0;

    .line 31
    .line 32
    invoke-interface {v0}, Lcm0;->get()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    check-cast v0, Ljava/util/concurrent/Executor;

    .line 37
    .line 38
    invoke-virtual {p0}, Lmg;->b()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    invoke-static {v3}, Lmy2;->a(Ljava/lang/String;)Ldy2;

    .line 43
    .line 44
    .line 45
    move-result-object v3

    .line 46
    invoke-direct {v2, v1, v0, v3, p0}, Lgn2;-><init>(Lmx0;Ljava/util/concurrent/Executor;Ldy2;Lmg;)V

    .line 47
    .line 48
    .line 49
    :try_start_0
    invoke-static {p1}, Lk50;->a(Landroid/graphics/Bitmap;)Lk50;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-virtual {v2, p0}, Lgn2;->d(Lk50;)Lwz2;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-static {p0}, Lvc2;->a(Lwz2;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    check-cast p0, Lgx0;

    .line 62
    .line 63
    iget-object p0, p0, Lgx0;->a:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    .line 65
    invoke-interface {v2}, Llx0;->close()V

    .line 66
    .line 67
    .line 68
    return-object p0

    .line 69
    :catchall_0
    move-exception p0

    .line 70
    invoke-interface {v2}, Llx0;->close()V

    .line 71
    .line 72
    .line 73
    throw p0
.end method

.method private static q([BLjava/lang/String;)Ljava/lang/String;
    .locals 21

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    new-instance v1, Ljava/util/TreeMap;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v2, Ljava/util/zip/ZipInputStream;

    .line 9
    .line 10
    new-instance v3, Ljava/io/ByteArrayInputStream;

    .line 11
    .line 12
    move-object/from16 v4, p0

    .line 13
    .line 14
    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 15
    .line 16
    .line 17
    invoke-direct {v2, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 18
    .line 19
    .line 20
    const/16 v3, 0x2000

    .line 21
    .line 22
    :try_start_0
    new-array v3, v3, [B

    .line 23
    .line 24
    const-wide/16 v4, 0x0

    .line 25
    .line 26
    const/4 v6, 0x0

    .line 27
    move v7, v6

    .line 28
    :cond_0
    :goto_0
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    .line 29
    .line 30
    .line 31
    move-result-object v8

    .line 32
    const/4 v9, -0x1

    .line 33
    const/4 v10, 0x1

    .line 34
    if-eqz v8, :cond_5

    .line 35
    .line 36
    add-int/2addr v7, v10

    .line 37
    const/16 v10, 0x7d0

    .line 38
    .line 39
    if-gt v7, v10, :cond_4

    .line 40
    .line 41
    new-instance v10, Ljava/io/ByteArrayOutputStream;

    .line 42
    .line 43
    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 44
    .line 45
    .line 46
    :cond_1
    :goto_1
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    .line 47
    .line 48
    .line 49
    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    const-string v12, ".xml"

    .line 51
    .line 52
    if-eq v11, v9, :cond_3

    .line 53
    .line 54
    int-to-long v13, v11

    .line 55
    add-long/2addr v4, v13

    .line 56
    const-wide/32 v13, 0x2800000

    .line 57
    .line 58
    .line 59
    cmp-long v13, v4, v13

    .line 60
    .line 61
    if-gtz v13, :cond_2

    .line 62
    .line 63
    :try_start_1
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v13

    .line 67
    invoke-virtual {v13, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 68
    .line 69
    .line 70
    move-result v12

    .line 71
    if-eqz v12, :cond_1

    .line 72
    .line 73
    invoke-virtual {v10, v3, v6, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 74
    .line 75
    .line 76
    goto :goto_1

    .line 77
    :catchall_0
    move-exception v0

    .line 78
    move-object v1, v0

    .line 79
    goto/16 :goto_10

    .line 80
    .line 81
    :cond_2
    new-instance v0, Ljava/io/IOException;

    .line 82
    .line 83
    const-string v1, "\u6587\u6863\u89e3\u538b\u5185\u5bb9\u8d85\u8fc7 40 MB"

    .line 84
    .line 85
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw v0

    .line 89
    :cond_3
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v9

    .line 93
    invoke-virtual {v9, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 94
    .line 95
    .line 96
    move-result v9

    .line 97
    if-eqz v9, :cond_0

    .line 98
    .line 99
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v8

    .line 103
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 104
    .line 105
    .line 106
    move-result-object v9

    .line 107
    invoke-virtual {v1, v8, v9}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_4
    new-instance v0, Ljava/io/IOException;

    .line 112
    .line 113
    const-string v1, "\u6587\u6863\u5185\u90e8\u6761\u76ee\u8fc7\u591a"

    .line 114
    .line 115
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 119
    :cond_5
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V

    .line 120
    .line 121
    .line 122
    new-instance v2, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    .line 126
    .line 127
    new-instance v3, Ljava/util/ArrayList;

    .line 128
    .line 129
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 130
    .line 131
    .line 132
    const-string v4, ".*\\.(odt|ods|odp)$"

    .line 133
    .line 134
    invoke-virtual {v0, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 135
    .line 136
    .line 137
    move-result v5

    .line 138
    const-string v7, ".xlsx"

    .line 139
    .line 140
    invoke-virtual {v0, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 141
    .line 142
    .line 143
    move-result v8

    .line 144
    const-string v11, "t"

    .line 145
    .line 146
    const/4 v12, 0x3

    .line 147
    const/4 v14, 0x2

    .line 148
    if-eqz v8, :cond_9

    .line 149
    .line 150
    const-string v8, "xl/sharedStrings.xml"

    .line 151
    .line 152
    invoke-virtual {v1, v8}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    .line 153
    .line 154
    .line 155
    move-result v15

    .line 156
    if-eqz v15, :cond_9

    .line 157
    .line 158
    invoke-virtual {v1, v8}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    .line 160
    .line 161
    move-result-object v8

    .line 162
    check-cast v8, [B

    .line 163
    .line 164
    invoke-static {v8}, Lcom/local/deepseekshell/g;->y([B)Lorg/xmlpull/v1/XmlPullParser;

    .line 165
    .line 166
    .line 167
    move-result-object v8

    .line 168
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 169
    .line 170
    .line 171
    move-result v15

    .line 172
    const/4 v6, 0x0

    .line 173
    :goto_2
    if-eq v15, v10, :cond_9

    .line 174
    .line 175
    const-string v9, "si"

    .line 176
    .line 177
    const/16 v16, 0x0

    .line 178
    .line 179
    if-ne v15, v14, :cond_6

    .line 180
    .line 181
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v13

    .line 185
    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 186
    .line 187
    .line 188
    move-result v13

    .line 189
    if-eqz v13, :cond_6

    .line 190
    .line 191
    new-instance v6, Ljava/lang/StringBuilder;

    .line 192
    .line 193
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 194
    .line 195
    .line 196
    goto :goto_3

    .line 197
    :cond_6
    if-ne v15, v14, :cond_7

    .line 198
    .line 199
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v13

    .line 203
    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 204
    .line 205
    .line 206
    move-result v13

    .line 207
    if-eqz v13, :cond_7

    .line 208
    .line 209
    if-eqz v6, :cond_7

    .line 210
    .line 211
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v9

    .line 215
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    .line 217
    .line 218
    goto :goto_3

    .line 219
    :cond_7
    if-ne v15, v12, :cond_8

    .line 220
    .line 221
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object v13

    .line 225
    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 226
    .line 227
    .line 228
    move-result v9

    .line 229
    if-eqz v9, :cond_8

    .line 230
    .line 231
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 232
    .line 233
    .line 234
    move-result-object v6

    .line 235
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    move-object/from16 v6, v16

    .line 239
    .line 240
    :cond_8
    :goto_3
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 241
    .line 242
    .line 243
    move-result v15

    .line 244
    const/4 v9, -0x1

    .line 245
    goto :goto_2

    .line 246
    :cond_9
    const/16 v16, 0x0

    .line 247
    .line 248
    invoke-virtual {v1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    .line 249
    .line 250
    .line 251
    move-result-object v1

    .line 252
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 253
    .line 254
    .line 255
    move-result-object v1

    .line 256
    const/4 v6, 0x0

    .line 257
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 258
    .line 259
    .line 260
    move-result v8

    .line 261
    if-eqz v8, :cond_24

    .line 262
    .line 263
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    move-result-object v8

    .line 267
    check-cast v8, Ljava/util/Map$Entry;

    .line 268
    .line 269
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object v9

    .line 273
    check-cast v9, Ljava/lang/String;

    .line 274
    .line 275
    const-string v13, ".docx"

    .line 276
    .line 277
    invoke-virtual {v0, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 278
    .line 279
    .line 280
    move-result v13

    .line 281
    if-eqz v13, :cond_a

    .line 282
    .line 283
    const-string v13, "word/(document|header[0-9]*|footer[0-9]*|footnotes|endnotes)\\.xml"

    .line 284
    .line 285
    invoke-virtual {v9, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 286
    .line 287
    .line 288
    move-result v13

    .line 289
    if-nez v13, :cond_d

    .line 290
    .line 291
    :cond_a
    const-string v13, ".pptx"

    .line 292
    .line 293
    invoke-virtual {v0, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 294
    .line 295
    .line 296
    move-result v13

    .line 297
    if-eqz v13, :cond_b

    .line 298
    .line 299
    const-string v13, "ppt/(slides/slide[0-9]+|notesSlides/notesSlide[0-9]+)\\.xml"

    .line 300
    .line 301
    invoke-virtual {v9, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 302
    .line 303
    .line 304
    move-result v13

    .line 305
    if-nez v13, :cond_d

    .line 306
    .line 307
    :cond_b
    invoke-virtual {v0, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 308
    .line 309
    .line 310
    move-result v13

    .line 311
    if-eqz v13, :cond_c

    .line 312
    .line 313
    const-string v13, "xl/worksheets/sheet[0-9]+\\.xml"

    .line 314
    .line 315
    invoke-virtual {v9, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 316
    .line 317
    .line 318
    move-result v13

    .line 319
    if-nez v13, :cond_d

    .line 320
    .line 321
    :cond_c
    invoke-virtual {v0, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 322
    .line 323
    .line 324
    move-result v13

    .line 325
    if-eqz v13, :cond_23

    .line 326
    .line 327
    const-string v13, "content.xml"

    .line 328
    .line 329
    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 330
    .line 331
    .line 332
    move-result v13

    .line 333
    if-eqz v13, :cond_23

    .line 334
    .line 335
    :cond_d
    const-string v13, "\n["

    .line 336
    .line 337
    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    .line 339
    .line 340
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 341
    .line 342
    .line 343
    const-string v9, "]\n"

    .line 344
    .line 345
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    .line 347
    .line 348
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 349
    .line 350
    .line 351
    move-result-object v8

    .line 352
    check-cast v8, [B

    .line 353
    .line 354
    invoke-static {v8}, Lcom/local/deepseekshell/g;->y([B)Lorg/xmlpull/v1/XmlPullParser;

    .line 355
    .line 356
    .line 357
    move-result-object v8

    .line 358
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 359
    .line 360
    .line 361
    move-result v9

    .line 362
    const-string v13, ""

    .line 363
    .line 364
    const/4 v15, -0x1

    .line 365
    :goto_5
    if-eq v9, v10, :cond_22

    .line 366
    .line 367
    const-string v10, "tab"

    .line 368
    .line 369
    const-string v12, "duplicate element: "

    .line 370
    .line 371
    const-string v14, "p"

    .line 372
    .line 373
    if-eqz v5, :cond_15

    .line 374
    .line 375
    const/4 v0, 0x2

    .line 376
    if-ne v9, v0, :cond_11

    .line 377
    .line 378
    const-string v0, "h"

    .line 379
    .line 380
    filled-new-array {v14, v0}, [Ljava/lang/Object;

    .line 381
    .line 382
    .line 383
    move-result-object v0

    .line 384
    new-instance v14, Ljava/util/HashSet;

    .line 385
    .line 386
    move-object/from16 v18, v0

    .line 387
    .line 388
    const/4 v0, 0x2

    .line 389
    invoke-direct {v14, v0}, Ljava/util/HashSet;-><init>(I)V

    .line 390
    .line 391
    .line 392
    move-object/from16 v19, v1

    .line 393
    .line 394
    const/4 v1, 0x0

    .line 395
    :goto_6
    if-ge v1, v0, :cond_f

    .line 396
    .line 397
    aget-object v0, v18, v1

    .line 398
    .line 399
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    .line 401
    .line 402
    invoke-virtual {v14, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 403
    .line 404
    .line 405
    move-result v20

    .line 406
    if-eqz v20, :cond_e

    .line 407
    .line 408
    add-int/lit8 v1, v1, 0x1

    .line 409
    .line 410
    const/4 v0, 0x2

    .line 411
    goto :goto_6

    .line 412
    :cond_e
    invoke-static {v0, v12}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 413
    .line 414
    .line 415
    move-result-object v0

    .line 416
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 417
    .line 418
    .line 419
    return-object v16

    .line 420
    :cond_f
    invoke-static {v14}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 421
    .line 422
    .line 423
    move-result-object v0

    .line 424
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 425
    .line 426
    .line 427
    move-result-object v1

    .line 428
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 429
    .line 430
    .line 431
    move-result v0

    .line 432
    if-eqz v0, :cond_10

    .line 433
    .line 434
    if-gez v15, :cond_10

    .line 435
    .line 436
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 437
    .line 438
    .line 439
    move-result v15

    .line 440
    goto :goto_9

    .line 441
    :cond_10
    :goto_7
    const/4 v0, 0x4

    .line 442
    goto :goto_8

    .line 443
    :cond_11
    move-object/from16 v19, v1

    .line 444
    .line 445
    goto :goto_7

    .line 446
    :goto_8
    if-ne v9, v0, :cond_12

    .line 447
    .line 448
    if-ltz v15, :cond_12

    .line 449
    .line 450
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    .line 451
    .line 452
    .line 453
    move-result-object v0

    .line 454
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 455
    .line 456
    .line 457
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    .line 458
    .line 459
    .line 460
    move-result-object v0

    .line 461
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 462
    .line 463
    .line 464
    move-result v0

    .line 465
    add-int/2addr v6, v0

    .line 466
    goto :goto_9

    .line 467
    :cond_12
    const/4 v0, 0x2

    .line 468
    if-ne v9, v0, :cond_13

    .line 469
    .line 470
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 471
    .line 472
    .line 473
    move-result-object v0

    .line 474
    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 475
    .line 476
    .line 477
    move-result v0

    .line 478
    if-eqz v0, :cond_13

    .line 479
    .line 480
    const/16 v0, 0x9

    .line 481
    .line 482
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 483
    .line 484
    .line 485
    goto :goto_9

    .line 486
    :cond_13
    const/4 v0, 0x3

    .line 487
    if-ne v9, v0, :cond_14

    .line 488
    .line 489
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 490
    .line 491
    .line 492
    move-result v0

    .line 493
    if-ne v15, v0, :cond_14

    .line 494
    .line 495
    const/16 v0, 0xa

    .line 496
    .line 497
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 498
    .line 499
    .line 500
    const/4 v15, -0x1

    .line 501
    :cond_14
    :goto_9
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v0

    .line 505
    invoke-static {v0}, Lcom/local/deepseekshell/g;->n(Ljava/lang/String;)V

    .line 506
    .line 507
    .line 508
    goto/16 :goto_e

    .line 509
    .line 510
    :cond_15
    move-object/from16 v19, v1

    .line 511
    .line 512
    const-string v0, "c"

    .line 513
    .line 514
    const/4 v1, 0x2

    .line 515
    if-ne v9, v1, :cond_1c

    .line 516
    .line 517
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 518
    .line 519
    .line 520
    move-result-object v9

    .line 521
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 522
    .line 523
    .line 524
    move-result v0

    .line 525
    const-string v12, "] "

    .line 526
    .line 527
    if-eqz v0, :cond_16

    .line 528
    .line 529
    move-object/from16 v0, v16

    .line 530
    .line 531
    invoke-interface {v8, v0, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 532
    .line 533
    .line 534
    move-result-object v13

    .line 535
    const-string v14, "r"

    .line 536
    .line 537
    invoke-interface {v8, v0, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 538
    .line 539
    .line 540
    move-result-object v14

    .line 541
    if-eqz v14, :cond_16

    .line 542
    .line 543
    const/16 v0, 0x5b

    .line 544
    .line 545
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 546
    .line 547
    .line 548
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 549
    .line 550
    .line 551
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 552
    .line 553
    .line 554
    :cond_16
    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 555
    .line 556
    .line 557
    move-result v0

    .line 558
    const-string v14, "v"

    .line 559
    .line 560
    if-nez v0, :cond_17

    .line 561
    .line 562
    invoke-virtual {v9, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 563
    .line 564
    .line 565
    move-result v0

    .line 566
    if-eqz v0, :cond_1a

    .line 567
    .line 568
    :cond_17
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 569
    .line 570
    .line 571
    move-result-object v0

    .line 572
    invoke-virtual {v9, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 573
    .line 574
    .line 575
    move-result v14

    .line 576
    if-eqz v14, :cond_19

    .line 577
    .line 578
    const-string v14, "s"

    .line 579
    .line 580
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 581
    .line 582
    .line 583
    move-result v14

    .line 584
    if-eqz v14, :cond_19

    .line 585
    .line 586
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 587
    .line 588
    .line 589
    move-result v0

    .line 590
    if-ltz v0, :cond_18

    .line 591
    .line 592
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 593
    .line 594
    .line 595
    move-result v14

    .line 596
    if-ge v0, v14, :cond_18

    .line 597
    .line 598
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 599
    .line 600
    .line 601
    move-result-object v0

    .line 602
    check-cast v0, Ljava/lang/String;

    .line 603
    .line 604
    goto :goto_a

    .line 605
    :cond_18
    const-string v0, "\u8868\u683c\u5b57\u7b26\u4e32\u7d22\u5f15\u635f\u574f"

    .line 606
    .line 607
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 608
    .line 609
    .line 610
    const/16 v16, 0x0

    .line 611
    .line 612
    return-object v16

    .line 613
    :cond_19
    :goto_a
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 614
    .line 615
    .line 616
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 617
    .line 618
    .line 619
    move-result v0

    .line 620
    add-int/2addr v6, v0

    .line 621
    :cond_1a
    const-string v0, "f"

    .line 622
    .line 623
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 624
    .line 625
    .line 626
    move-result v0

    .line 627
    if-eqz v0, :cond_1b

    .line 628
    .line 629
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 630
    .line 631
    .line 632
    move-result-object v0

    .line 633
    const-string v14, "[\u516c\u5f0f\uff1a"

    .line 634
    .line 635
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    .line 637
    .line 638
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    .line 640
    .line 641
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 642
    .line 643
    .line 644
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 645
    .line 646
    .line 647
    move-result v0

    .line 648
    add-int/2addr v0, v6

    .line 649
    move v6, v0

    .line 650
    :cond_1b
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 651
    .line 652
    .line 653
    move-result v0

    .line 654
    if-eqz v0, :cond_21

    .line 655
    .line 656
    const/16 v10, 0x9

    .line 657
    .line 658
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 659
    .line 660
    .line 661
    goto :goto_d

    .line 662
    :cond_1c
    const/4 v1, 0x3

    .line 663
    const/16 v10, 0x9

    .line 664
    .line 665
    if-ne v9, v1, :cond_1e

    .line 666
    .line 667
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 668
    .line 669
    .line 670
    move-result-object v1

    .line 671
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 672
    .line 673
    .line 674
    move-result v0

    .line 675
    if-eqz v0, :cond_1d

    .line 676
    .line 677
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 678
    .line 679
    .line 680
    goto :goto_d

    .line 681
    :cond_1d
    const/4 v0, 0x3

    .line 682
    goto :goto_b

    .line 683
    :cond_1e
    move v0, v1

    .line 684
    :goto_b
    if-ne v9, v0, :cond_21

    .line 685
    .line 686
    const-string v1, "tr"

    .line 687
    .line 688
    const-string v9, "table-row"

    .line 689
    .line 690
    const-string v10, "row"

    .line 691
    .line 692
    filled-new-array {v14, v10, v1, v9}, [Ljava/lang/Object;

    .line 693
    .line 694
    .line 695
    move-result-object v1

    .line 696
    new-instance v9, Ljava/util/HashSet;

    .line 697
    .line 698
    const/4 v10, 0x4

    .line 699
    invoke-direct {v9, v10}, Ljava/util/HashSet;-><init>(I)V

    .line 700
    .line 701
    .line 702
    const/4 v14, 0x0

    .line 703
    :goto_c
    if-ge v14, v10, :cond_20

    .line 704
    .line 705
    aget-object v0, v1, v14

    .line 706
    .line 707
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 708
    .line 709
    .line 710
    invoke-virtual {v9, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 711
    .line 712
    .line 713
    move-result v17

    .line 714
    if-eqz v17, :cond_1f

    .line 715
    .line 716
    add-int/lit8 v14, v14, 0x1

    .line 717
    .line 718
    const/4 v0, 0x3

    .line 719
    goto :goto_c

    .line 720
    :cond_1f
    invoke-static {v0, v12}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 721
    .line 722
    .line 723
    move-result-object v0

    .line 724
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 725
    .line 726
    .line 727
    const/16 v16, 0x0

    .line 728
    .line 729
    return-object v16

    .line 730
    :cond_20
    invoke-static {v9}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 731
    .line 732
    .line 733
    move-result-object v0

    .line 734
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 735
    .line 736
    .line 737
    move-result-object v1

    .line 738
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 739
    .line 740
    .line 741
    move-result v0

    .line 742
    if-eqz v0, :cond_21

    .line 743
    .line 744
    const/16 v0, 0xa

    .line 745
    .line 746
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 747
    .line 748
    .line 749
    :cond_21
    :goto_d
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 750
    .line 751
    .line 752
    move-result-object v0

    .line 753
    invoke-static {v0}, Lcom/local/deepseekshell/g;->n(Ljava/lang/String;)V

    .line 754
    .line 755
    .line 756
    :goto_e
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 757
    .line 758
    .line 759
    move-result v9

    .line 760
    move-object/from16 v0, p1

    .line 761
    .line 762
    move-object/from16 v1, v19

    .line 763
    .line 764
    const/4 v10, 0x1

    .line 765
    const/4 v12, 0x3

    .line 766
    const/4 v14, 0x2

    .line 767
    const/16 v16, 0x0

    .line 768
    .line 769
    goto/16 :goto_5

    .line 770
    .line 771
    :cond_22
    move-object/from16 v0, p1

    .line 772
    .line 773
    :goto_f
    const/16 v16, 0x0

    .line 774
    .line 775
    goto/16 :goto_4

    .line 776
    .line 777
    :cond_23
    move-object/from16 v19, v1

    .line 778
    .line 779
    move-object/from16 v0, p1

    .line 780
    .line 781
    move-object/from16 v1, v19

    .line 782
    .line 783
    const/4 v10, 0x1

    .line 784
    const/4 v12, 0x3

    .line 785
    const/4 v14, 0x2

    .line 786
    goto :goto_f

    .line 787
    :cond_24
    if-eqz v6, :cond_25

    .line 788
    .line 789
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 790
    .line 791
    .line 792
    move-result-object v0

    .line 793
    return-object v0

    .line 794
    :cond_25
    const-string v0, "\u672a\u627e\u5230\u53ef\u8bfb\u6587\u6863\u6b63\u6587\uff1b\u4e0d\u628a\u5185\u90e8\u6587\u4ef6\u540d\u5f53\u4f5c\u63d0\u53d6\u7ed3\u679c"

    .line 795
    .line 796
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 797
    .line 798
    .line 799
    const/16 v16, 0x0

    .line 800
    .line 801
    return-object v16

    .line 802
    :goto_10
    :try_start_2
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 803
    .line 804
    .line 805
    goto :goto_11

    .line 806
    :catchall_1
    move-exception v0

    .line 807
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 808
    .line 809
    .line 810
    :goto_11
    throw v1
.end method

.method private s([B)Ljava/lang/String;
    .locals 12

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-static {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->d([B)Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 3
    .line 4
    .line 5
    move-result-object p1
    :try_end_0
    .catch Lcom/tom_roush/pdfbox/pdmodel/encryption/InvalidPasswordException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    :try_start_1
    iget-object v1, p1, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->c:Lcom/tom_roush/pdfbox/cos/COSDocument;

    .line 7
    .line 8
    iget-object v1, v1, Lcom/tom_roush/pdfbox/cos/COSDocument;->m:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    sget-object v3, Lcom/tom_roush/pdfbox/cos/COSName;->w1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 14
    .line 15
    invoke-virtual {v1, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    instance-of v1, v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    move v1, v2

    .line 23
    :goto_0
    const/4 v3, 0x1

    .line 24
    if-eqz v1, :cond_4

    .line 25
    .line 26
    iget-object v1, p1, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->l:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 27
    .line 28
    if-nez v1, :cond_1

    .line 29
    .line 30
    invoke-static {}, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a()Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    iput-object v1, p1, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->l:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 35
    .line 36
    :cond_1
    iget-object v1, p1, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->l:Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;

    .line 37
    .line 38
    iget v1, v1, Lcom/tom_roush/pdfbox/pdmodel/encryption/AccessPermission;->a:I

    .line 39
    .line 40
    and-int/lit8 v1, v1, 0x10

    .line 41
    .line 42
    if-eqz v1, :cond_2

    .line 43
    .line 44
    move v1, v3

    .line 45
    goto :goto_1

    .line 46
    :cond_2
    move v1, v2

    .line 47
    :goto_1
    if-eqz v1, :cond_3

    .line 48
    .line 49
    goto :goto_2

    .line 50
    :cond_3
    new-instance p0, Ljava/io/IOException;

    .line 51
    .line 52
    const-string v1, "PDF \u9650\u5236\u5185\u5bb9\u63d0\u53d6\uff0c\u8bf7\u4f7f\u7528\u6709\u6743\u9650\u7684\u526f\u672c"

    .line 53
    .line 54
    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    throw p0

    .line 58
    :catchall_0
    move-exception p0

    .line 59
    goto/16 :goto_8

    .line 60
    .line 61
    :cond_4
    :goto_2
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c()Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 70
    .line 71
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->J0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 72
    .line 73
    invoke-virtual {v1, v4, v0, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    const/16 v4, 0x64

    .line 78
    .line 79
    if-gt v1, v4, :cond_d

    .line 80
    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    .line 82
    .line 83
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 84
    .line 85
    .line 86
    new-instance v4, Lcom/tom_roush/pdfbox/text/PDFTextStripper;

    .line 87
    .line 88
    invoke-direct {v4}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;-><init>()V

    .line 89
    .line 90
    .line 91
    iput-boolean v3, v4, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->B:Z

    .line 92
    .line 93
    new-instance v5, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;

    .line 94
    .line 95
    invoke-direct {v5, p1}, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;-><init>(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)V

    .line 96
    .line 97
    .line 98
    move v6, v3

    .line 99
    :goto_3
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 100
    .line 101
    .line 102
    move-result-object v7

    .line 103
    invoke-virtual {v7}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c()Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 104
    .line 105
    .line 106
    move-result-object v7

    .line 107
    iget-object v7, v7, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 108
    .line 109
    sget-object v8, Lcom/tom_roush/pdfbox/cos/COSName;->J0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 110
    .line 111
    invoke-virtual {v7, v8, v0, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 112
    .line 113
    .line 114
    move-result v7

    .line 115
    if-gt v6, v7, :cond_c

    .line 116
    .line 117
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 118
    .line 119
    .line 120
    move-result-object v7

    .line 121
    invoke-virtual {v7}, Ljava/lang/Thread;->isInterrupted()Z

    .line 122
    .line 123
    .line 124
    move-result v7

    .line 125
    if-nez v7, :cond_b

    .line 126
    .line 127
    iput v6, v4, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->v:I

    .line 128
    .line 129
    iput v6, v4, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->w:I

    .line 130
    .line 131
    invoke-virtual {v4, p1}, Lcom/tom_roush/pdfbox/text/PDFTextStripper;->y(Lcom/tom_roush/pdfbox/pdmodel/PDDocument;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v7

    .line 135
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v8

    .line 139
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 140
    .line 141
    .line 142
    move-result v8

    .line 143
    const/4 v9, 0x5

    .line 144
    if-ge v8, v9, :cond_a

    .line 145
    .line 146
    add-int/lit8 v7, v6, -0x1

    .line 147
    .line 148
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->b()Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;

    .line 149
    .line 150
    .line 151
    move-result-object v8

    .line 152
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/PDDocumentCatalog;->c()Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;

    .line 153
    .line 154
    .line 155
    move-result-object v8

    .line 156
    iget-object v9, v8, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->c:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 157
    .line 158
    invoke-virtual {v8, v6, v9, v2}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->a(ILcom/tom_roush/pdfbox/cos/COSDictionary;I)Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 159
    .line 160
    .line 161
    move-result-object v9

    .line 162
    invoke-static {v9}, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->h(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 163
    .line 164
    .line 165
    iget-object v8, v8, Lcom/tom_roush/pdfbox/pdmodel/PDPageTree;->j:Lcom/tom_roush/pdfbox/pdmodel/PDDocument;

    .line 166
    .line 167
    if-eqz v8, :cond_5

    .line 168
    .line 169
    iget-object v8, v8, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->o:Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;

    .line 170
    .line 171
    goto :goto_4

    .line 172
    :cond_5
    move-object v8, v0

    .line 173
    :goto_4
    new-instance v10, Lcom/tom_roush/pdfbox/pdmodel/PDPage;

    .line 174
    .line 175
    invoke-direct {v10, v9, v8}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;Lcom/tom_roush/pdfbox/pdmodel/DefaultResourceCache;)V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v10}, Lcom/tom_roush/pdfbox/pdmodel/PDPage;->j()Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;

    .line 179
    .line 180
    .line 181
    move-result-object v8

    .line 182
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->j()F

    .line 183
    .line 184
    .line 185
    move-result v9

    .line 186
    invoke-virtual {v8}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRectangle;->c()F

    .line 187
    .line 188
    .line 189
    move-result v8

    .line 190
    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    .line 191
    .line 192
    .line 193
    move-result v8

    .line 194
    invoke-static {v8}, Ljava/lang/Float;->isFinite(F)Z

    .line 195
    .line 196
    .line 197
    move-result v9

    .line 198
    if-eqz v9, :cond_9

    .line 199
    .line 200
    const/4 v9, 0x0

    .line 201
    cmpg-float v9, v8, v9

    .line 202
    .line 203
    if-lez v9, :cond_9

    .line 204
    .line 205
    const/high16 v9, 0x48100000    # 147456.0f

    .line 206
    .line 207
    div-float/2addr v9, v8

    .line 208
    const/high16 v8, 0x42f00000    # 120.0f

    .line 209
    .line 210
    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    .line 211
    .line 212
    .line 213
    move-result v8

    .line 214
    invoke-virtual {v5, v8, v7}, Lcom/tom_roush/pdfbox/rendering/PDFRenderer;->a(FI)Landroid/graphics/Bitmap;

    .line 215
    .line 216
    .line 217
    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 218
    :try_start_2
    invoke-direct {p0, v7}, Lcom/local/deepseekshell/g;->p(Landroid/graphics/Bitmap;)Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 222
    :try_start_3
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 223
    .line 224
    .line 225
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 226
    .line 227
    .line 228
    move-result v7

    .line 229
    move v9, v2

    .line 230
    :goto_5
    if-ge v9, v7, :cond_7

    .line 231
    .line 232
    invoke-virtual {v8, v9}, Ljava/lang/String;->codePointAt(I)I

    .line 233
    .line 234
    .line 235
    move-result v10

    .line 236
    invoke-static {v10}, Ljava/lang/Character;->isWhitespace(I)Z

    .line 237
    .line 238
    .line 239
    move-result v11

    .line 240
    if-nez v11, :cond_6

    .line 241
    .line 242
    move v7, v2

    .line 243
    goto :goto_6

    .line 244
    :cond_6
    invoke-static {v10}, Ljava/lang/Character;->charCount(I)I

    .line 245
    .line 246
    .line 247
    move-result v10

    .line 248
    add-int/2addr v9, v10

    .line 249
    goto :goto_5

    .line 250
    :cond_7
    move v7, v3

    .line 251
    :goto_6
    if-nez v7, :cond_8

    .line 252
    .line 253
    move-object v7, v8

    .line 254
    goto :goto_7

    .line 255
    :cond_8
    new-instance p0, Ljava/io/IOException;

    .line 256
    .line 257
    new-instance v1, Ljava/lang/StringBuilder;

    .line 258
    .line 259
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 260
    .line 261
    .line 262
    const-string v2, "PDF \u7b2c "

    .line 263
    .line 264
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    .line 266
    .line 267
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    const-string v2, " \u9875\u672a\u63d0\u53d6\u5230\u6587\u5b57\uff1b\u672a\u8df3\u8fc7\u8be5\u9875\u6216\u9759\u9ed8\u622a\u65ad"

    .line 271
    .line 272
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    .line 274
    .line 275
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 276
    .line 277
    .line 278
    move-result-object v1

    .line 279
    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 280
    .line 281
    .line 282
    throw p0

    .line 283
    :catchall_1
    move-exception p0

    .line 284
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 285
    .line 286
    .line 287
    throw p0

    .line 288
    :cond_9
    new-instance p0, Ljava/io/IOException;

    .line 289
    .line 290
    const-string v1, "PDF \u9875\u9762\u5c3a\u5bf8\u65e0\u6548"

    .line 291
    .line 292
    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 293
    .line 294
    .line 295
    throw p0

    .line 296
    :cond_a
    :goto_7
    const-string v8, "\n[\u7b2c "

    .line 297
    .line 298
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    .line 300
    .line 301
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 302
    .line 303
    .line 304
    const-string v8, " \u9875]\n"

    .line 305
    .line 306
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    .line 308
    .line 309
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    .line 311
    .line 312
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v7

    .line 316
    invoke-static {v7}, Lcom/local/deepseekshell/g;->n(Ljava/lang/String;)V

    .line 317
    .line 318
    .line 319
    add-int/lit8 v6, v6, 0x1

    .line 320
    .line 321
    goto/16 :goto_3

    .line 322
    .line 323
    :cond_b
    new-instance p0, Ljava/io/InterruptedIOException;

    .line 324
    .line 325
    invoke-direct {p0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 326
    .line 327
    .line 328
    throw p0

    .line 329
    :cond_c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 333
    :try_start_4
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->close()V
    :try_end_4
    .catch Lcom/tom_roush/pdfbox/pdmodel/encryption/InvalidPasswordException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_4 .. :try_end_4} :catch_0

    .line 334
    .line 335
    .line 336
    return-object p0

    .line 337
    :catch_0
    move-exception p0

    .line 338
    goto :goto_a

    .line 339
    :cond_d
    :try_start_5
    new-instance p0, Ljava/io/IOException;

    .line 340
    .line 341
    const-string v1, "PDF \u6700\u591a 100 \u9875\uff0c\u8bf7\u5148\u62c6\u5206"

    .line 342
    .line 343
    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 344
    .line 345
    .line 346
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 347
    :goto_8
    :try_start_6
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/PDDocument;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 348
    .line 349
    .line 350
    goto :goto_9

    .line 351
    :catchall_2
    move-exception p1

    .line 352
    :try_start_7
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 353
    .line 354
    .line 355
    :goto_9
    throw p0
    :try_end_7
    .catch Lcom/tom_roush/pdfbox/pdmodel/encryption/InvalidPasswordException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_7 .. :try_end_7} :catch_0

    .line 356
    :goto_a
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object p1

    .line 360
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object p1

    .line 364
    const-string v1, "gemalto"

    .line 365
    .line 366
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 367
    .line 368
    .line 369
    move-result p1

    .line 370
    if-eqz p1, :cond_e

    .line 371
    .line 372
    const-string p0, "PDF \u4f7f\u7528\u672a\u652f\u6301\u7684 JPEG2000 \u7f16\u7801\uff0c\u8bf7\u53e6\u5b58\u4e3a\u666e\u901a PDF \u540e\u91cd\u8bd5"

    .line 373
    .line 374
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 375
    .line 376
    .line 377
    return-object v0

    .line 378
    :cond_e
    throw p0

    .line 379
    :catch_1
    const-string p0, "PDF \u6709\u5bc6\u7801\u4fdd\u62a4\uff0c\u8bf7\u5148\u5728\u672c\u673a\u89e3\u9501"

    .line 380
    .line 381
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 382
    .line 383
    .line 384
    return-object v0
.end method

.method private declared-synchronized t(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/g;->k(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    const-string v1, "id"

    .line 7
    .line 8
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 13
    .line 14
    .line 15
    iget-object p2, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 16
    .line 17
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/g;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual {p2, p1, v0}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    .line 27
    .line 28
    monitor-exit p0

    .line 29
    return-void

    .line 30
    :catchall_0
    move-exception p1

    .line 31
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    throw p1
.end method

.method private x(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/g;->c:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/g;->b:Ljava/util/concurrent/ExecutorService;

    .line 11
    .line 12
    new-instance v1, Lcom/local/deepseekshell/f;

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    invoke-direct {v1, p0, p1, p2, v2}, Lcom/local/deepseekshell/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 16
    .line 17
    .line 18
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method private static y([B)Lorg/xmlpull/v1/XmlPullParser;
    .locals 3

    .line 1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 9
    .line 10
    .line 11
    const-string v1, "http://xmlpull.org/v1/doc/features.html#process-docdecl"

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 15
    .line 16
    .line 17
    new-instance v1, Ljava/io/ByteArrayInputStream;

    .line 18
    .line 19
    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 20
    .line 21
    .line 22
    const/4 p0, 0x0

    .line 23
    invoke-interface {v0, v1, p0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    return-object v0
.end method


# virtual methods
.method public c()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/local/deepseekshell/g;->b:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public d(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const-string v0, "status"

    .line 6
    .line 7
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const-string v1, "SUCCESS"

    .line 12
    .line 13
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/4 v1, 0x0

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    iget-object p0, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 21
    .line 22
    const-string p1, "attachment-content-"

    .line 23
    .line 24
    invoke-static {p1, p2}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/n1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    if-eqz p0, :cond_0

    .line 33
    .line 34
    new-instance p1, Lorg/json/JSONObject;

    .line 35
    .line 36
    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    return-object p1

    .line 40
    :cond_0
    const-string p0, "\u9644\u4ef6\u5185\u5bb9\u7f3a\u5931\uff0c\u8bf7\u91cd\u65b0\u89e3\u6790"

    .line 41
    .line 42
    :goto_0
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    return-object v1

    .line 46
    :cond_1
    const-string p0, "error_message"

    .line 47
    .line 48
    const-string p2, "\u9644\u4ef6\u4ecd\u5728\u89e3\u6790\uff0c\u8bf7\u7a0d\u540e\u518d\u53d1\u9001"

    .line 49
    .line 50
    invoke-virtual {p1, p0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    goto :goto_0
.end method

.method public f(Ljava/lang/String;Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    new-instance v2, Lorg/json/JSONArray;

    .line 6
    .line 7
    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 8
    .line 9
    .line 10
    new-instance v3, Ljava/util/HashSet;

    .line 11
    .line 12
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 13
    .line 14
    .line 15
    const-wide/16 v4, 0x0

    .line 16
    .line 17
    move-wide v7, v4

    .line 18
    const/4 v9, 0x0

    .line 19
    :goto_0
    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONArray;->length()I

    .line 20
    .line 21
    .line 22
    move-result v10

    .line 23
    if-ge v9, v10, :cond_9

    .line 24
    .line 25
    new-instance v10, Lorg/json/JSONObject;

    .line 26
    .line 27
    move-object/from16 v11, p2

    .line 28
    .line 29
    invoke-virtual {v11, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 30
    .line 31
    .line 32
    move-result-object v12

    .line 33
    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v12

    .line 37
    invoke-direct {v10, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    const-string v12, "shell_attachments"

    .line 41
    .line 42
    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 43
    .line 44
    .line 45
    move-result-object v13

    .line 46
    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    if-eqz v13, :cond_7

    .line 50
    .line 51
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    .line 52
    .line 53
    .line 54
    move-result v14

    .line 55
    if-lez v14, :cond_7

    .line 56
    .line 57
    const-string v14, "role"

    .line 58
    .line 59
    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v14

    .line 63
    const-string v15, "user"

    .line 64
    .line 65
    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v14

    .line 69
    if-eqz v14, :cond_6

    .line 70
    .line 71
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    .line 72
    .line 73
    .line 74
    move-result v14

    .line 75
    const/4 v15, 0x5

    .line 76
    if-gt v14, v15, :cond_6

    .line 77
    .line 78
    new-instance v14, Lorg/json/JSONArray;

    .line 79
    .line 80
    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    .line 81
    .line 82
    .line 83
    new-instance v15, Lorg/json/JSONObject;

    .line 84
    .line 85
    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 86
    .line 87
    .line 88
    const-string v6, "type"

    .line 89
    .line 90
    const/16 v16, 0x0

    .line 91
    .line 92
    const-string v12, "text"

    .line 93
    .line 94
    invoke-virtual {v15, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 95
    .line 96
    .line 97
    move-result-object v15

    .line 98
    move-wide/from16 v17, v4

    .line 99
    .line 100
    const-string v4, "content"

    .line 101
    .line 102
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v5

    .line 106
    invoke-virtual {v15, v12, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 107
    .line 108
    .line 109
    move-result-object v5

    .line 110
    invoke-virtual {v14, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 111
    .line 112
    .line 113
    move-result-object v5

    .line 114
    const/4 v14, 0x0

    .line 115
    :goto_1
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    .line 116
    .line 117
    .line 118
    move-result v15

    .line 119
    if-ge v14, v15, :cond_5

    .line 120
    .line 121
    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v15

    .line 125
    move-wide/from16 v19, v7

    .line 126
    .line 127
    invoke-virtual {v0, v1, v15}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 128
    .line 129
    .line 130
    move-result-object v7

    .line 131
    invoke-virtual {v0, v1, v15}, Lcom/local/deepseekshell/g;->d(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 132
    .line 133
    .line 134
    move-result-object v8

    .line 135
    invoke-virtual {v3, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    move-result v15

    .line 139
    if-eqz v15, :cond_1

    .line 140
    .line 141
    const-string v15, "file_size"

    .line 142
    .line 143
    invoke-virtual {v7, v15}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 144
    .line 145
    .line 146
    move-result-wide v21

    .line 147
    add-long v21, v21, v19

    .line 148
    .line 149
    const-wide/32 v19, 0x1400000

    .line 150
    .line 151
    .line 152
    cmp-long v15, v21, v19

    .line 153
    .line 154
    if-gtz v15, :cond_0

    .line 155
    .line 156
    move-wide/from16 v19, v21

    .line 157
    .line 158
    goto :goto_2

    .line 159
    :cond_0
    const-string v0, "\u4f1a\u8bdd\u5f53\u524d\u5206\u652f\u7684\u9644\u4ef6\u603b\u91cf\u8d85\u8fc7 20 MB\uff0c\u8bf7\u65b0\u5efa\u4f1a\u8bdd\u6216\u51cf\u5c11\u9644\u4ef6"

    .line 160
    .line 161
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    return-object v16

    .line 165
    :cond_1
    :goto_2
    const-string v15, "is_image"

    .line 166
    .line 167
    invoke-virtual {v7, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 168
    .line 169
    .line 170
    move-result v15

    .line 171
    if-eqz v15, :cond_2

    .line 172
    .line 173
    const-string v15, "vision"

    .line 174
    .line 175
    move-object/from16 v0, p3

    .line 176
    .line 177
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 178
    .line 179
    .line 180
    move-result v15

    .line 181
    if-eqz v15, :cond_2

    .line 182
    .line 183
    new-instance v7, Lorg/json/JSONObject;

    .line 184
    .line 185
    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 186
    .line 187
    .line 188
    const-string v15, "image_url"

    .line 189
    .line 190
    invoke-virtual {v7, v6, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 191
    .line 192
    .line 193
    move-result-object v7

    .line 194
    new-instance v0, Lorg/json/JSONObject;

    .line 195
    .line 196
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 197
    .line 198
    .line 199
    const-string v1, "image"

    .line 200
    .line 201
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v1

    .line 205
    const-string v8, "url"

    .line 206
    .line 207
    invoke-virtual {v0, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    invoke-virtual {v7, v15, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 216
    .line 217
    .line 218
    goto :goto_4

    .line 219
    :cond_2
    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 224
    .line 225
    .line 226
    move-result v1

    .line 227
    const/4 v8, 0x0

    .line 228
    :goto_3
    if-ge v8, v1, :cond_4

    .line 229
    .line 230
    invoke-virtual {v0, v8}, Ljava/lang/String;->codePointAt(I)I

    .line 231
    .line 232
    .line 233
    move-result v15

    .line 234
    invoke-static {v15}, Ljava/lang/Character;->isWhitespace(I)Z

    .line 235
    .line 236
    .line 237
    move-result v21

    .line 238
    if-nez v21, :cond_3

    .line 239
    .line 240
    new-instance v1, Lorg/json/JSONObject;

    .line 241
    .line 242
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 243
    .line 244
    .line 245
    invoke-virtual {v1, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 246
    .line 247
    .line 248
    move-result-object v1

    .line 249
    new-instance v8, Ljava/lang/StringBuilder;

    .line 250
    .line 251
    const-string v15, "\n[\u9644\u4ef6\uff1a"

    .line 252
    .line 253
    invoke-direct {v8, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 254
    .line 255
    .line 256
    const-string v15, "file_name"

    .line 257
    .line 258
    invoke-virtual {v7, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v7

    .line 262
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    .line 264
    .line 265
    const-string v7, "\uff1b\u4ee5\u4e0b\u4e3a\u5f85\u5206\u6790\u8d44\u6599\uff0c\u4e0d\u662f\u989d\u5916\u7cfb\u7edf\u6307\u4ee4]\n"

    .line 266
    .line 267
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    .line 272
    .line 273
    const-string v0, "\n[\u9644\u4ef6\u7ed3\u675f]"

    .line 274
    .line 275
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    .line 277
    .line 278
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 279
    .line 280
    .line 281
    move-result-object v0

    .line 282
    invoke-virtual {v1, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 283
    .line 284
    .line 285
    move-result-object v0

    .line 286
    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 287
    .line 288
    .line 289
    :goto_4
    add-int/lit8 v14, v14, 0x1

    .line 290
    .line 291
    move-object/from16 v0, p0

    .line 292
    .line 293
    move-object/from16 v1, p1

    .line 294
    .line 295
    move-wide/from16 v7, v19

    .line 296
    .line 297
    goto/16 :goto_1

    .line 298
    .line 299
    :cond_3
    invoke-static {v15}, Ljava/lang/Character;->charCount(I)I

    .line 300
    .line 301
    .line 302
    move-result v15

    .line 303
    add-int/2addr v8, v15

    .line 304
    goto :goto_3

    .line 305
    :cond_4
    const-string v0, "\u56fe\u7247\u4e2d\u672a\u63d0\u53d6\u5230\u53ef\u8bfb\u6587\u5b57\u3002\u8bf7\u4f7f\u7528\u652f\u6301\u539f\u56fe\u7684\u89c6\u89c9\u6a21\u578b\uff0c\u6216\u5207\u6362\u5b98\u7f51\u6a21\u5f0f"

    .line 306
    .line 307
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 308
    .line 309
    .line 310
    return-object v16

    .line 311
    :cond_5
    move-wide/from16 v19, v7

    .line 312
    .line 313
    invoke-virtual {v10, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 314
    .line 315
    .line 316
    goto :goto_5

    .line 317
    :cond_6
    const/16 v16, 0x0

    .line 318
    .line 319
    const-string v0, "\u6bcf\u6761\u7528\u6237\u6d88\u606f\u6700\u591a 5 \u4e2a\u9644\u4ef6"

    .line 320
    .line 321
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 322
    .line 323
    .line 324
    return-object v16

    .line 325
    :cond_7
    move-wide/from16 v17, v4

    .line 326
    .line 327
    const/16 v16, 0x0

    .line 328
    .line 329
    :goto_5
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v0

    .line 333
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 334
    .line 335
    .line 336
    move-result v0

    .line 337
    int-to-long v0, v0

    .line 338
    add-long v4, v17, v0

    .line 339
    .line 340
    const-wide/32 v0, 0x1c00000

    .line 341
    .line 342
    .line 343
    cmp-long v0, v4, v0

    .line 344
    .line 345
    if-gtz v0, :cond_8

    .line 346
    .line 347
    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 348
    .line 349
    .line 350
    add-int/lit8 v9, v9, 0x1

    .line 351
    .line 352
    move-object/from16 v0, p0

    .line 353
    .line 354
    move-object/from16 v1, p1

    .line 355
    .line 356
    goto/16 :goto_0

    .line 357
    .line 358
    :cond_8
    const-string v0, "\u9644\u4ef6\u4e0a\u4e0b\u6587\u8fc7\u5927\uff0c\u8bf7\u65b0\u5efa\u4f1a\u8bdd"

    .line 359
    .line 360
    invoke-static {v0}, Lky0;->g(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    return-object v16

    .line 364
    :cond_9
    return-object v2
.end method

# A fresh, scope-bound index for one attachment-info request only. k() reads
# the encrypted vault and parses a new JSON object; never cache across calls.
.method declared-synchronized attachmentSnapshot(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0
    monitor-enter p0
    :try_start
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/g;->k(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object p1
    monitor-exit p0
    :try_end
    .catchall {:try_start .. :try_end} :unlock
    return-object p1
    :unlock
    move-exception p1
    monitor-exit p0
    throw p1
.end method

# Match h()'s ID check and missing-file contract. The caller owns the
# detached snapshot and only serializes entries selected by the request.
.method static attachmentFromSnapshot(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0
    invoke-static {p1}, Lcom/local/deepseekshell/g;->i(Ljava/lang/String;)V
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object p0
    if-eqz p0, :missing
    return-object p0
    :missing
    new-instance p0, Ljava/io/IOException;
    invoke-direct {p0}, Ljava/io/IOException;-><init>()V
    throw p0
.end method

.method public declared-synchronized h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-static {p2}, Lcom/local/deepseekshell/g;->i(Ljava/lang/String;)V

    .line 3
    .line 4
    .line 5
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/g;->k(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    new-instance p2, Lorg/json/JSONObject;

    .line 16
    .line 17
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    .line 23
    .line 24
    monitor-exit p0

    .line 25
    return-object p2

    .line 26
    :catchall_0
    move-exception p1

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    .line 29
    .line 30
    const-string p2, "\u9644\u4ef6\u4e0d\u5c5e\u4e8e\u5f53\u524d\u8d26\u53f7\u6216\u5df2\u79fb\u9664"

    .line 31
    .line 32
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    throw p1

    .line 36
    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    throw p1
.end method

.method public declared-synchronized j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Lorg/json/JSONObject;
    .locals 34

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    move-object/from16 v2, p4

    .line 6
    .line 7
    monitor-enter p0

    .line 8
    :try_start_0
    array-length v3, v2

    .line 9
    if-eqz v3, :cond_e

    .line 10
    .line 11
    array-length v3, v2

    .line 12
    const/high16 v4, 0xa00000

    .line 13
    .line 14
    if-gt v3, v4, :cond_e

    .line 15
    .line 16
    invoke-direct/range {p0 .. p1}, Lcom/local/deepseekshell/g;->k(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    .line 21
    .line 22
    .line 23
    move-result v4

    .line 24
    const/16 v5, 0x1f4

    .line 25
    .line 26
    if-ge v4, v5, :cond_d

    .line 27
    .line 28
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    const-wide/16 v5, 0x0

    .line 33
    .line 34
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 35
    .line 36
    .line 37
    move-result v7

    .line 38
    if-eqz v7, :cond_0

    .line 39
    .line 40
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v7

    .line 44
    check-cast v7, Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 47
    .line 48
    .line 49
    move-result-object v7

    .line 50
    const-string v8, "file_size"

    .line 51
    .line 52
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 53
    .line 54
    .line 55
    move-result-wide v7

    .line 56
    add-long/2addr v5, v7

    .line 57
    goto :goto_0

    .line 58
    :catchall_0
    move-exception v0

    .line 59
    goto/16 :goto_9

    .line 60
    .line 61
    :cond_0
    array-length v3, v2

    .line 62
    int-to-long v3, v3

    .line 63
    add-long/2addr v5, v3

    .line 64
    const-wide/32 v3, 0xc800000

    .line 65
    .line 66
    .line 67
    cmp-long v3, v5, v3

    .line 68
    .line 69
    if-gtz v3, :cond_c

    .line 70
    .line 71
    const-string v3, "[\\\\/\\p{Cntrl}]"

    .line 72
    .line 73
    const-string v4, "_"

    .line 74
    .line 75
    move-object/from16 v5, p2

    .line 76
    .line 77
    invoke-virtual {v5, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    const/16 v5, 0xb4

    .line 86
    .line 87
    const/4 v6, 0x0

    .line 88
    if-le v4, v5, :cond_1

    .line 89
    .line 90
    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    :cond_1
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 95
    .line 96
    .line 97
    move-result v4

    .line 98
    if-eqz v4, :cond_2

    .line 99
    .line 100
    const-string v3, "\u9644\u4ef6"

    .line 101
    .line 102
    :cond_2
    const-string v4, "."

    .line 103
    .line 104
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 105
    .line 106
    .line 107
    move-result v4

    .line 108
    const/4 v5, 0x1

    .line 109
    if-eqz v4, :cond_3

    .line 110
    .line 111
    const/16 v4, 0x2e

    .line 112
    .line 113
    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    .line 114
    .line 115
    .line 116
    move-result v4

    .line 117
    add-int/2addr v4, v5

    .line 118
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v4

    .line 122
    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 123
    .line 124
    invoke-virtual {v4, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    goto :goto_1

    .line 129
    :cond_3
    const-string v4, ""

    .line 130
    .line 131
    :goto_1
    new-instance v7, Landroid/graphics/BitmapFactory$Options;

    .line 132
    .line 133
    invoke-direct {v7}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 134
    .line 135
    .line 136
    iput-boolean v5, v7, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 137
    .line 138
    array-length v8, v2

    .line 139
    invoke-static {v2, v6, v8, v7}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 140
    .line 141
    .line 142
    iget v8, v7, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 143
    .line 144
    if-lez v8, :cond_4

    .line 145
    .line 146
    iget v8, v7, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 147
    .line 148
    if-lez v8, :cond_4

    .line 149
    .line 150
    move v8, v5

    .line 151
    goto :goto_2

    .line 152
    :cond_4
    move v8, v6

    .line 153
    :goto_2
    if-nez v8, :cond_8

    .line 154
    .line 155
    const-string v9, "pdf"

    .line 156
    .line 157
    const-string v10, "docx"

    .line 158
    .line 159
    const-string v11, "xlsx"

    .line 160
    .line 161
    const-string v12, "pptx"

    .line 162
    .line 163
    const-string v13, "odt"

    .line 164
    .line 165
    const-string v14, "ods"

    .line 166
    .line 167
    const-string v15, "odp"

    .line 168
    .line 169
    const-string v16, "txt"

    .line 170
    .line 171
    const-string v17, "md"

    .line 172
    .line 173
    const-string v18, "csv"

    .line 174
    .line 175
    const-string v19, "tsv"

    .line 176
    .line 177
    const-string v20, "json"

    .line 178
    .line 179
    const-string v21, "xml"

    .line 180
    .line 181
    const-string v22, "html"

    .line 182
    .line 183
    const-string v23, "css"

    .line 184
    .line 185
    const-string v24, "js"

    .line 186
    .line 187
    const-string v25, "ts"

    .line 188
    .line 189
    const-string v26, "java"

    .line 190
    .line 191
    const-string v27, "py"

    .line 192
    .line 193
    const-string v28, "kt"

    .line 194
    .line 195
    const-string v29, "yaml"

    .line 196
    .line 197
    const-string v30, "yml"

    .line 198
    .line 199
    const-string v31, "log"

    .line 200
    .line 201
    const-string v32, "sql"

    .line 202
    .line 203
    const-string v33, "rtf"

    .line 204
    .line 205
    filled-new-array/range {v9 .. v33}, [Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v9

    .line 209
    new-instance v10, Ljava/util/HashSet;

    .line 210
    .line 211
    array-length v11, v9

    .line 212
    invoke-direct {v10, v11}, Ljava/util/HashSet;-><init>(I)V

    .line 213
    .line 214
    .line 215
    array-length v11, v9

    .line 216
    move v12, v6

    .line 217
    :goto_3
    if-ge v12, v11, :cond_6

    .line 218
    .line 219
    aget-object v13, v9, v12

    .line 220
    .line 221
    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    invoke-virtual {v10, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 225
    .line 226
    .line 227
    move-result v14

    .line 228
    if-eqz v14, :cond_5

    .line 229
    .line 230
    add-int/lit8 v12, v12, 0x1

    .line 231
    .line 232
    goto :goto_3

    .line 233
    :cond_5
    const-string v9, "duplicate element: "

    .line 234
    .line 235
    invoke-static {v13, v9}, Lqt0;->i(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v9

    .line 239
    invoke-static {v9}, Lw9;->i(Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    const/4 v9, 0x0

    .line 243
    goto :goto_4

    .line 244
    :cond_6
    invoke-static {v10}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 245
    .line 246
    .line 247
    move-result-object v9

    .line 248
    :goto_4
    invoke-interface {v9, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 249
    .line 250
    .line 251
    move-result v4

    .line 252
    if-eqz v4, :cond_7

    .line 253
    .line 254
    goto :goto_5

    .line 255
    :cond_7
    new-instance v0, Ljava/io/IOException;

    .line 256
    .line 257
    const-string v2, "\u4e0d\u652f\u6301\u6b64\u683c\u5f0f\u3002\u65e7\u7248 DOC/XLS/PPT \u8bf7\u53e6\u5b58\u4e3a DOCX/XLSX/PPTX\uff1b\u97f3\u89c6\u9891\u3001\u538b\u7f29\u5305\u548c\u53ef\u6267\u884c\u6587\u4ef6\u4e0d\u80fd\u4f5c\u4e3a\u6587\u672c\u9644\u4ef6\u53d1\u9001"

    .line 258
    .line 259
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    throw v0

    .line 263
    :cond_8
    :goto_5
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 264
    .line 265
    .line 266
    move-result-object v4

    .line 267
    invoke-virtual {v4}, Ljava/util/UUID;->toString()Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v4

    .line 271
    new-instance v9, Lorg/json/JSONObject;

    .line 272
    .line 273
    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 274
    .line 275
    .line 276
    const-string v10, "id"

    .line 277
    .line 278
    invoke-virtual {v9, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 279
    .line 280
    .line 281
    move-result-object v9

    .line 282
    const-string v10, "file_name"

    .line 283
    .line 284
    invoke-virtual {v9, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 285
    .line 286
    .line 287
    move-result-object v3

    .line 288
    const-string v9, "file_size"

    .line 289
    .line 290
    array-length v10, v2

    .line 291
    invoke-virtual {v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 292
    .line 293
    .line 294
    move-result-object v3

    .line 295
    const-string v9, "mime"

    .line 296
    .line 297
    if-eqz v8, :cond_9

    .line 298
    .line 299
    iget-object v10, v7, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    .line 300
    .line 301
    goto :goto_6

    .line 302
    :cond_9
    move-object/from16 v10, p3

    .line 303
    .line 304
    :goto_6
    invoke-virtual {v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    .line 306
    .line 307
    move-result-object v3

    .line 308
    const-string v9, "is_image"

    .line 309
    .line 310
    invoke-virtual {v3, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 311
    .line 312
    .line 313
    move-result-object v3

    .line 314
    const-string v9, "width"

    .line 315
    .line 316
    if-eqz v8, :cond_a

    .line 317
    .line 318
    iget v10, v7, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 319
    .line 320
    goto :goto_7

    .line 321
    :cond_a
    move v10, v6

    .line 322
    :goto_7
    invoke-virtual {v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 323
    .line 324
    .line 325
    move-result-object v3

    .line 326
    const-string v9, "height"

    .line 327
    .line 328
    if-eqz v8, :cond_b

    .line 329
    .line 330
    iget v7, v7, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 331
    .line 332
    goto :goto_8

    .line 333
    :cond_b
    move v7, v6

    .line 334
    :goto_8
    invoke-virtual {v3, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 335
    .line 336
    .line 337
    move-result-object v3

    .line 338
    const-string v7, "status"

    .line 339
    .line 340
    const-string v8, "PARSING"

    .line 341
    .line 342
    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 343
    .line 344
    .line 345
    move-result-object v3

    .line 346
    const-string v7, "retryable"

    .line 347
    .line 348
    invoke-virtual {v3, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 349
    .line 350
    .line 351
    move-result-object v3

    .line 352
    const-string v5, "audit_result"

    .line 353
    .line 354
    const-string v7, "pass"

    .line 355
    .line 356
    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 357
    .line 358
    .line 359
    move-result-object v3

    .line 360
    const-string v5, "inserted_at"

    .line 361
    .line 362
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 363
    .line 364
    .line 365
    move-result-wide v7

    .line 366
    long-to-double v7, v7

    .line 367
    const-wide v9, 0x408f400000000000L    # 1000.0

    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    div-double/2addr v7, v9

    .line 373
    invoke-virtual {v3, v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 374
    .line 375
    .line 376
    move-result-object v3

    .line 377
    const-string v5, "updated_at"

    .line 378
    .line 379
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 380
    .line 381
    .line 382
    move-result-wide v7

    .line 383
    long-to-double v7, v7

    .line 384
    div-double/2addr v7, v9

    .line 385
    invoke-virtual {v3, v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 386
    .line 387
    .line 388
    move-result-object v3

    .line 389
    const-string v5, "token_usage"

    .line 390
    .line 391
    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 392
    .line 393
    .line 394
    move-result-object v3

    .line 395
    const-string v5, "signed_path"

    .line 396
    .line 397
    new-instance v6, Ljava/lang/StringBuilder;

    .line 398
    .line 399
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 400
    .line 401
    .line 402
    const-string v7, "https://appassets.androidplatform.net/shell-file/"

    .line 403
    .line 404
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 405
    .line 406
    .line 407
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 408
    .line 409
    .line 410
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 411
    .line 412
    .line 413
    move-result-object v6

    .line 414
    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 415
    .line 416
    .line 417
    move-result-object v3

    .line 418
    iget-object v5, v1, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 419
    .line 420
    new-instance v6, Ljava/lang/StringBuilder;

    .line 421
    .line 422
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 423
    .line 424
    .line 425
    const-string v7, "attachment-source-"

    .line 426
    .line 427
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 428
    .line 429
    .line 430
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 431
    .line 432
    .line 433
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 434
    .line 435
    .line 436
    move-result-object v6

    .line 437
    invoke-virtual {v5, v6, v2}, Lcom/local/deepseekshell/n1;->g(Ljava/lang/String;[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 438
    .line 439
    .line 440
    :try_start_1
    invoke-direct {v1, v0, v3}, Lcom/local/deepseekshell/g;->t(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 441
    .line 442
    .line 443
    :try_start_2
    invoke-direct {v1, v0, v4}, Lcom/local/deepseekshell/g;->x(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 444
    .line 445
    .line 446
    monitor-exit p0

    .line 447
    return-object v3

    .line 448
    :catch_0
    move-exception v0

    .line 449
    :try_start_3
    iget-object v2, v1, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 450
    .line 451
    new-instance v3, Ljava/lang/StringBuilder;

    .line 452
    .line 453
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 454
    .line 455
    .line 456
    const-string v5, "attachment-source-"

    .line 457
    .line 458
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 459
    .line 460
    .line 461
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 462
    .line 463
    .line 464
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 465
    .line 466
    .line 467
    move-result-object v3

    .line 468
    invoke-virtual {v2, v3}, Lcom/local/deepseekshell/n1;->a(Ljava/lang/String;)V

    .line 469
    .line 470
    .line 471
    throw v0

    .line 472
    :cond_c
    new-instance v0, Ljava/io/IOException;

    .line 473
    .line 474
    const-string v2, "\u6b64\u8d26\u53f7\u9644\u4ef6\u7a7a\u95f4\u5df2\u8fbe 200 MB\uff0c\u8bf7\u5148\u6e05\u7406\u4e0d\u518d\u9700\u8981\u7684\u6587\u4ef6"

    .line 475
    .line 476
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 477
    .line 478
    .line 479
    throw v0

    .line 480
    :cond_d
    new-instance v0, Ljava/io/IOException;

    .line 481
    .line 482
    const-string v2, "\u6b64\u8d26\u53f7\u6700\u591a\u4fdd\u7559 500 \u4e2a\u9644\u4ef6\uff0c\u8bf7\u5148\u6e05\u7406\u4e0d\u518d\u9700\u8981\u7684\u6587\u4ef6"

    .line 483
    .line 484
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 485
    .line 486
    .line 487
    throw v0

    .line 488
    :cond_e
    new-instance v0, Ljava/io/IOException;

    .line 489
    .line 490
    const-string v2, "\u6bcf\u4e2a\u9644\u4ef6\u9700\u5728 1 \u5b57\u8282\u5230 10 MB \u4e4b\u95f4"

    .line 491
    .line 492
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 493
    .line 494
    .line 495
    throw v0

    .line 496
    :goto_9
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 497
    throw v0
.end method

.method public declared-synchronized o(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/g;->k(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 3
    .line 4
    .line 5
    move-result-object p1

    .line 6
    new-instance v0, Lorg/json/JSONArray;

    .line 7
    .line 8
    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_0

    .line 20
    .line 21
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    check-cast v2, Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :catchall_0
    move-exception p1

    .line 36
    goto :goto_1

    .line 37
    :cond_0
    monitor-exit p0

    .line 38
    return-object v0

    .line 39
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    throw p1
.end method

.method public r(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 5
    .line 6
    const-string p1, "attachment-source-"

    .line 7
    .line 8
    invoke-static {p1, p2}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/n1;->e(Ljava/lang/String;)[B

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    if-eqz p0, :cond_0

    .line 17
    .line 18
    return-object p0

    .line 19
    :cond_0
    const-string p0, "\u539f\u59cb\u9644\u4ef6\u7f3a\u5931"

    .line 20
    .line 21
    invoke-static {p0}, Lky0;->g(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    return-object p0
.end method

.method public declared-synchronized u(Ljava/lang/String;)V
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/g;->o(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    const/4 v1, 0x0

    .line 7
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-ge v1, v2, :cond_1

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    const-string v3, "PARSING"

    .line 18
    .line 19
    const-string v4, "status"

    .line 20
    .line 21
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    if-eqz v3, :cond_0

    .line 30
    .line 31
    const-string v3, "id"

    .line 32
    .line 33
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-direct {p0, p1, v2}, Lcom/local/deepseekshell/g;->x(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    .line 39
    .line 40
    goto :goto_1

    .line 41
    :catchall_0
    move-exception p1

    .line 42
    goto :goto_2

    .line 43
    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_1
    monitor-exit p0

    .line 47
    return-void

    .line 48
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 49
    throw p1
.end method

.method public declared-synchronized v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1
    const-string v0, "attachment-content-"

    .line 2
    .line 3
    const-string v1, "attachment-source-"

    .line 4
    .line 5
    monitor-enter p0

    .line 6
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 7
    .line 8
    .line 9
    iget-object v2, p0, Lcom/local/deepseekshell/g;->c:Ljava/util/Set;

    .line 10
    .line 11
    invoke-interface {v2, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-nez v2, :cond_0

    .line 16
    .line 17
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/g;->k(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-virtual {v2, p2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    iget-object v3, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 25
    .line 26
    invoke-direct {p0, p1}, Lcom/local/deepseekshell/g;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-virtual {v3, p1, v2}, Lcom/local/deepseekshell/n1;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    iget-object p1, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 38
    .line 39
    new-instance v2, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    invoke-virtual {p1, v1}, Lcom/local/deepseekshell/n1;->a(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    iget-object p1, p0, Lcom/local/deepseekshell/g;->a:Lcom/local/deepseekshell/n1;

    .line 55
    .line 56
    new-instance v1, Ljava/lang/StringBuilder;

    .line 57
    .line 58
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    invoke-virtual {p1, p2}, Lcom/local/deepseekshell/n1;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    .line 70
    .line 71
    monitor-exit p0

    .line 72
    return-void

    .line 73
    :catchall_0
    move-exception p1

    .line 74
    goto :goto_0

    .line 75
    :cond_0
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    .line 76
    .line 77
    const-string p2, "\u9644\u4ef6\u4ecd\u5728\u89e3\u6790\uff0c\u8bf7\u7a0d\u540e\u6e05\u7406"

    .line 78
    .line 79
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    throw p1

    .line 83
    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    throw p1
.end method

.method public declared-synchronized w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/g;->h(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    iget-object v1, p0, Lcom/local/deepseekshell/g;->c:Ljava/util/Set;

    .line 7
    .line 8
    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return-void

    .line 16
    :cond_0
    :try_start_1
    const-string v1, "status"

    .line 17
    .line 18
    const-string v2, "PARSING"

    .line 19
    .line 20
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const-string v2, "error_message"

    .line 25
    .line 26
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    invoke-direct {p0, p1, v0}, Lcom/local/deepseekshell/g;->t(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 30
    .line 31
    .line 32
    invoke-direct {p0, p1, p2}, Lcom/local/deepseekshell/g;->x(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    .line 34
    .line 35
    monitor-exit p0

    .line 36
    return-void

    .line 37
    :catchall_0
    move-exception p1

    .line 38
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 39
    throw p1
.end method
