.class public Lorg/mozilla/geckoview/CrashReporter;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoCrashReporter"

.field private static final MINI_DUMP_PATH_KEY:Ljava/lang/String; = "upload_file_minidump"

.field private static final PRODUCT_ID:Ljava/lang/String; = "{eeb82917-e434-4870-8148-5c03d4caa81b}"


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

.method private static computeMinidumpHash(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 1
    new-instance v0, Ljava/io/FileInputStream;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 4
    .line 5
    .line 6
    :try_start_0
    const-string p0, "SHA-256"

    .line 7
    .line 8
    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    const/16 v1, 0x1000

    .line 13
    .line 14
    new-array v1, v1, [B

    .line 15
    .line 16
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    const/4 v3, -0x1

    .line 21
    const/4 v4, 0x0

    .line 22
    if-eq v2, v3, :cond_0

    .line 23
    .line 24
    invoke-virtual {p0, v1, v4, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :catchall_0
    move-exception p0

    .line 29
    goto :goto_3

    .line 30
    :catch_0
    move-exception p0

    .line 31
    goto :goto_2

    .line 32
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    const/16 v1, 0x40

    .line 42
    .line 43
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 44
    .line 45
    .line 46
    :goto_1
    array-length v1, p0

    .line 47
    if-ge v4, v1, :cond_1

    .line 48
    .line 49
    aget-byte v1, p0, v4

    .line 50
    .line 51
    and-int/lit16 v1, v1, 0xf0

    .line 52
    .line 53
    shr-int/lit8 v1, v1, 0x4

    .line 54
    .line 55
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    aget-byte v1, p0, v4

    .line 63
    .line 64
    and-int/lit8 v1, v1, 0xf

    .line 65
    .line 66
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    add-int/lit8 v4, v4, 0x1

    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    return-object p0

    .line 81
    :goto_2
    :try_start_1
    new-instance v1, Ljava/io/IOException;

    .line 82
    .line 83
    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 84
    .line 85
    .line 86
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 87
    :goto_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 88
    .line 89
    .line 90
    throw p0
.end method

.method private static generateBoundary()Ljava/lang/String;
    .locals 6

    .line 1
    invoke-static {}, Ljava/lang/Math;->random()D

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    const-wide v2, 0x41dfffffffc00000L    # 2.147483647E9

    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    mul-double/2addr v0, v2

    .line 11
    double-to-int v0, v0

    .line 12
    invoke-static {}, Ljava/lang/Math;->random()D

    .line 13
    .line 14
    .line 15
    move-result-wide v4

    .line 16
    mul-double/2addr v4, v2

    .line 17
    double-to-int v1, v4

    .line 18
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    const-string v1, "---------------------------%08X%08X"

    .line 31
    .line 32
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    return-object v0
.end method

.method private static getCrashAnnotations(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;
    .locals 0

    .line 1
    :try_start_0
    new-instance p1, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;

    .line 2
    .line 3
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    invoke-direct {p1, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 11
    .line 12
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 16
    .line 17
    const-string p3, "{eeb82917-e434-4870-8148-5c03d4caa81b}"

    .line 18
    .line 19
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Manufacturer:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 23
    .line 24
    sget-object p3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Model:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 30
    .line 31
    sget-object p3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Board:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 37
    .line 38
    sget-object p3, Landroid/os/Build;->BOARD:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Brand:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 44
    .line 45
    sget-object p3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 46
    .line 47
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Device:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 51
    .line 52
    sget-object p3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 53
    .line 54
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Display:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 58
    .line 59
    sget-object p3, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    .line 60
    .line 61
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Fingerprint:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 65
    .line 66
    sget-object p3, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 67
    .line 68
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_CPU_ABI:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 72
    .line 73
    sget-object p3, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    .line 74
    .line 75
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_PackageName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 79
    .line 80
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-virtual {p1, p2, p0}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 85
    .line 86
    .line 87
    :try_start_1
    sget-object p0, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_CPU_ABI2:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 88
    .line 89
    sget-object p2, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;

    .line 90
    .line 91
    invoke-virtual {p1, p0, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V

    .line 92
    .line 93
    .line 94
    sget-object p0, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Hardware:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 95
    .line 96
    sget-object p2, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    .line 97
    .line 98
    invoke-virtual {p1, p0, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 99
    .line 100
    .line 101
    goto :goto_0

    .line 102
    :catch_0
    move-exception p0

    .line 103
    :try_start_2
    const-string p2, "GeckoCrashReporter"

    .line 104
    .line 105
    const-string p3, "Exception while sending SDK version 8 keys"

    .line 106
    .line 107
    invoke-static {p2, p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    .line 109
    .line 110
    :goto_0
    sget-object p0, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_Version:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 111
    .line 112
    new-instance p2, Ljava/lang/StringBuilder;

    .line 113
    .line 114
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 115
    .line 116
    .line 117
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 118
    .line 119
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    const-string p3, " ("

    .line 123
    .line 124
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    sget-object p3, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    .line 128
    .line 129
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    const-string p3, ")"

    .line 133
    .line 134
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object p2

    .line 141
    invoke-virtual {p1, p0, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->put(Lorg/mozilla/geckoview/CrashReport$Annotation;Ljava/lang/Object;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 142
    .line 143
    .line 144
    return-object p1

    .line 145
    :catch_1
    move-exception p0

    .line 146
    new-instance p1, Ljava/io/IOException;

    .line 147
    .line 148
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 149
    .line 150
    .line 151
    throw p1
.end method

.method private static readStringsFromReader(Ljava/io/BufferedReader;)Ljava/util/HashMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    if-eqz v1, :cond_1

    .line 11
    .line 12
    const/16 v2, 0x3d

    .line 13
    .line 14
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    const/4 v3, -0x1

    .line 19
    if-eq v2, v3, :cond_0

    .line 20
    .line 21
    const/4 v3, 0x0

    .line 22
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    add-int/lit8 v2, v2, 0x1

    .line 27
    .line 28
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-static {v1}, Lorg/mozilla/geckoview/CrashReporter;->unescape(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    return-object v0
.end method

.method private static sendAnnotations(Ljava/io/OutputStream;Ljava/lang/String;Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "--"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p1, "\r\nContent-Disposition: form-data; name=\"extra\"; filename=\"extra.json\"\r\nContent-Type: application/json\r\n\r\n"

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    const-string p2, "UTF-8"

    .line 32
    .line 33
    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 38
    .line 39
    .line 40
    const/16 p1, 0xa

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public static sendCrashReport(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/Intent;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 403
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/CrashReporter;->sendCrashReport(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static sendCrashReport(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/os/Bundle;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 396
    new-instance v0, Ljava/io/File;

    const-string v1, "minidumpPath"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 397
    new-instance v1, Ljava/io/File;

    const-string v2, "extrasPath"

    invoke-virtual {p1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 398
    invoke-static {p0, v0, v1, p2}, Lorg/mozilla/geckoview/CrashReporter;->sendCrashReport(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static sendCrashReport(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 399
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/geckoview/CrashReporter;->getCrashAnnotations(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;

    move-result-object p0

    .line 400
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ServerURL:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->optString(Lorg/mozilla/geckoview/CrashReport$Annotation;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    .line 401
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "No server url present"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 402
    :cond_0
    invoke-static {p2, p1, p0}, Lorg/mozilla/geckoview/CrashReporter;->sendCrashReport(Ljava/lang/String;Ljava/io/File;Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private static sendCrashReport(Ljava/lang/String;Ljava/io/File;Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    const-string v1, "Failed to submit crash report"

    .line 2
    .line 3
    const-string v0, "Received failure HTTP response code from server: "

    .line 4
    .line 5
    const-string v2, "Successfully sent crash report: "

    .line 6
    .line 7
    const-string v3, "\r\n--"

    .line 8
    .line 9
    const-string v4, "multipart/form-data; boundary="

    .line 10
    .line 11
    new-instance v5, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v6, "Sending crash report: "

    .line 14
    .line 15
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v6

    .line 22
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v5

    .line 29
    const-string v6, "GeckoCrashReporter"

    .line 30
    .line 31
    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;->sanitizeForReport()V

    .line 35
    .line 36
    .line 37
    const/4 v5, 0x0

    .line 38
    :try_start_0
    new-instance v7, Ljava/net/URL;

    .line 39
    .line 40
    const-string v8, "UTF-8"

    .line 41
    .line 42
    move-object/from16 v9, p0

    .line 43
    .line 44
    invoke-static {v9, v8}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v8

    .line 48
    invoke-direct {v7, v8}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    new-instance v9, Ljava/net/URI;

    .line 52
    .line 53
    invoke-virtual {v7}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v10

    .line 57
    invoke-virtual {v7}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v11

    .line 61
    invoke-virtual {v7}, Ljava/net/URL;->getHost()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v12

    .line 65
    invoke-virtual {v7}, Ljava/net/URL;->getPort()I

    .line 66
    .line 67
    .line 68
    move-result v13

    .line 69
    invoke-virtual {v7}, Ljava/net/URL;->getPath()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v14

    .line 73
    invoke-virtual {v7}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v15

    .line 77
    invoke-virtual {v7}, Ljava/net/URL;->getRef()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v16

    .line 81
    invoke-direct/range {v9 .. v16}, Ljava/net/URI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    invoke-static {v9}, Lfb2;->b(Ljava/net/URI;)Ljava/net/URLConnection;

    .line 85
    .line 86
    .line 87
    move-result-object v7

    .line 88
    check-cast v7, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 89
    .line 90
    :try_start_1
    const-string v8, "POST"

    .line 91
    .line 92
    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    invoke-static {}, Lorg/mozilla/geckoview/CrashReporter;->generateBoundary()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v8

    .line 99
    const/4 v9, 0x1

    .line 100
    invoke-virtual {v7, v9}, Ljava/net/URLConnection;->setDoOutput(Z)V

    .line 101
    .line 102
    .line 103
    const-string v9, "Content-Type"

    .line 104
    .line 105
    new-instance v10, Ljava/lang/StringBuilder;

    .line 106
    .line 107
    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v4

    .line 117
    invoke-virtual {v7, v9, v4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    const-string v4, "Content-Encoding"

    .line 121
    .line 122
    const-string v9, "gzip"

    .line 123
    .line 124
    invoke-virtual {v7, v4, v9}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    new-instance v4, Ljava/util/zip/GZIPOutputStream;

    .line 128
    .line 129
    invoke-virtual {v7}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    .line 130
    .line 131
    .line 132
    move-result-object v9

    .line 133
    invoke-direct {v4, v9}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 134
    .line 135
    .line 136
    move-object/from16 v9, p2

    .line 137
    .line 138
    invoke-static {v4, v8, v9}, Lorg/mozilla/geckoview/CrashReporter;->sendAnnotations(Ljava/io/OutputStream;Ljava/lang/String;Lorg/mozilla/geckoview/CrashReporter$CrashAnnotations;)V

    .line 139
    .line 140
    .line 141
    const-string v9, "upload_file_minidump"

    .line 142
    .line 143
    move-object/from16 v10, p1

    .line 144
    .line 145
    invoke-static {v4, v8, v9, v10}, Lorg/mozilla/geckoview/CrashReporter;->sendFile(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    .line 146
    .line 147
    .line 148
    new-instance v9, Ljava/lang/StringBuilder;

    .line 149
    .line 150
    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    const-string v3, "--\r\n"

    .line 157
    .line 158
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v3

    .line 165
    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    .line 166
    .line 167
    .line 168
    move-result-object v3

    .line 169
    invoke-virtual {v4, v3}, Ljava/io/OutputStream;->write([B)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 176
    .line 177
    .line 178
    :try_start_2
    new-instance v3, Ljava/io/BufferedReader;

    .line 179
    .line 180
    new-instance v4, Ljava/io/InputStreamReader;

    .line 181
    .line 182
    invoke-virtual {v7}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 183
    .line 184
    .line 185
    move-result-object v8

    .line 186
    invoke-direct {v4, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 187
    .line 188
    .line 189
    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 190
    .line 191
    .line 192
    :try_start_3
    invoke-static {v3}, Lorg/mozilla/geckoview/CrashReporter;->readStringsFromReader(Ljava/io/BufferedReader;)Ljava/util/HashMap;

    .line 193
    .line 194
    .line 195
    move-result-object v4

    .line 196
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 197
    .line 198
    .line 199
    move-result v5

    .line 200
    const/16 v8, 0xc8

    .line 201
    .line 202
    if-ne v5, v8, :cond_1

    .line 203
    .line 204
    const-string v0, "CrashID"

    .line 205
    .line 206
    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    check-cast v0, Ljava/lang/String;

    .line 211
    .line 212
    if-eqz v0, :cond_0

    .line 213
    .line 214
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v2

    .line 218
    invoke-static {v6, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    .line 220
    .line 221
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 222
    .line 223
    .line 224
    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 225
    :try_start_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 226
    .line 227
    .line 228
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 229
    .line 230
    .line 231
    return-object v0

    .line 232
    :catchall_0
    move-exception v0

    .line 233
    move-object v5, v7

    .line 234
    goto/16 :goto_6

    .line 235
    .line 236
    :catch_0
    move-exception v0

    .line 237
    move-object v5, v7

    .line 238
    goto/16 :goto_5

    .line 239
    .line 240
    :catch_1
    move-exception v0

    .line 241
    :try_start_5
    new-instance v2, Ljava/lang/Exception;

    .line 242
    .line 243
    invoke-direct {v2, v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 244
    .line 245
    .line 246
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 247
    .line 248
    .line 249
    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 250
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 251
    .line 252
    .line 253
    return-object v0

    .line 254
    :catchall_1
    move-exception v0

    .line 255
    move-object v5, v3

    .line 256
    goto :goto_3

    .line 257
    :catch_2
    move-exception v0

    .line 258
    move-object v5, v3

    .line 259
    goto :goto_1

    .line 260
    :cond_0
    :try_start_6
    const-string v0, "Server rejected crash report"

    .line 261
    .line 262
    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    .line 264
    .line 265
    goto :goto_0

    .line 266
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    .line 267
    .line 268
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 272
    .line 273
    .line 274
    move-result v0

    .line 275
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 276
    .line 277
    .line 278
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 279
    .line 280
    .line 281
    move-result-object v0

    .line 282
    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 283
    .line 284
    .line 285
    :goto_0
    :try_start_7
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 286
    .line 287
    .line 288
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 289
    .line 290
    .line 291
    new-instance v0, Ljava/lang/Exception;

    .line 292
    .line 293
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 294
    .line 295
    .line 296
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    return-object v0

    .line 301
    :catch_3
    move-exception v0

    .line 302
    :try_start_8
    new-instance v2, Ljava/lang/Exception;

    .line 303
    .line 304
    invoke-direct {v2, v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 305
    .line 306
    .line 307
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 308
    .line 309
    .line 310
    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 311
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 312
    .line 313
    .line 314
    return-object v0

    .line 315
    :catchall_2
    move-exception v0

    .line 316
    goto :goto_3

    .line 317
    :catch_4
    move-exception v0

    .line 318
    :goto_1
    :try_start_9
    new-instance v2, Ljava/lang/Exception;

    .line 319
    .line 320
    invoke-direct {v2, v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 321
    .line 322
    .line 323
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 324
    .line 325
    .line 326
    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 327
    if-eqz v5, :cond_2

    .line 328
    .line 329
    :try_start_a
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 330
    .line 331
    .line 332
    goto :goto_2

    .line 333
    :catch_5
    move-exception v0

    .line 334
    :try_start_b
    new-instance v2, Ljava/lang/Exception;

    .line 335
    .line 336
    invoke-direct {v2, v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 337
    .line 338
    .line 339
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 340
    .line 341
    .line 342
    move-result-object v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 343
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 344
    .line 345
    .line 346
    return-object v0

    .line 347
    :cond_2
    :goto_2
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 348
    .line 349
    .line 350
    return-object v0

    .line 351
    :goto_3
    if-eqz v5, :cond_3

    .line 352
    .line 353
    :try_start_c
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_6
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 354
    .line 355
    .line 356
    goto :goto_4

    .line 357
    :catch_6
    move-exception v0

    .line 358
    :try_start_d
    new-instance v2, Ljava/lang/Exception;

    .line 359
    .line 360
    invoke-direct {v2, v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 361
    .line 362
    .line 363
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 364
    .line 365
    .line 366
    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 367
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 368
    .line 369
    .line 370
    return-object v0

    .line 371
    :cond_3
    :goto_4
    :try_start_e
    throw v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 372
    :catchall_3
    move-exception v0

    .line 373
    goto :goto_6

    .line 374
    :catch_7
    move-exception v0

    .line 375
    :goto_5
    :try_start_f
    new-instance v2, Ljava/lang/Exception;

    .line 376
    .line 377
    invoke-direct {v2, v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 378
    .line 379
    .line 380
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 381
    .line 382
    .line 383
    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    .line 384
    if-eqz v5, :cond_4

    .line 385
    .line 386
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 387
    .line 388
    .line 389
    :cond_4
    return-object v0

    .line 390
    :goto_6
    if-eqz v5, :cond_5

    .line 391
    .line 392
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 393
    .line 394
    .line 395
    :cond_5
    throw v0
.end method

.method private static sendFile(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "--"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p1, "\r\nContent-Disposition: form-data; name=\""

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string p1, "\"; filename=\""

    .line 20
    .line 21
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    const-string p1, "\"\r\nContent-Type: application/octet-stream\r\n\r\n"

    .line 32
    .line 33
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 45
    .line 46
    .line 47
    new-instance p1, Ljava/io/FileInputStream;

    .line 48
    .line 49
    invoke-direct {p1, p3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    .line 57
    .line 58
    .line 59
    move-result-wide v3

    .line 60
    invoke-static {p0}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    .line 61
    .line 62
    .line 63
    move-result-object v5

    .line 64
    const-wide/16 v1, 0x0

    .line 65
    .line 66
    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V

    .line 70
    .line 71
    .line 72
    return-void
.end method

.method private static unescape(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    const-string v0, "\\\\\\\\"

    .line 2
    .line 3
    const-string v1, "\\"

    .line 4
    .line 5
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v0, "\\\\n"

    .line 10
    .line 11
    const-string v1, "\n"

    .line 12
    .line 13
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    const-string v0, "\\\\t"

    .line 18
    .line 19
    const-string v1, "\t"

    .line 20
    .line 21
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method
