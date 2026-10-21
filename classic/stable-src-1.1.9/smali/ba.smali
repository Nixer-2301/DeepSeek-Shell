.class public final synthetic Lba;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lrv0;


# instance fields
.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lba;->c:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 9

    .line 1
    iget p0, p0, Lba;->c:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 7
    .line 8
    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 9
    .line 10
    .line 11
    throw p0

    .line 12
    :pswitch_0
    :try_start_0
    const-string p0, "androidx.media3.effect.DefaultVideoFrameProcessor$Factory$Builder"

    .line 13
    .line 14
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    return-object p0

    .line 19
    :catch_0
    move-exception v0

    .line 20
    move-object p0, v0

    .line 21
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 22
    .line 23
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 24
    .line 25
    .line 26
    throw v0

    .line 27
    :pswitch_1
    const-string p0, "ro.vendor.api_level"

    .line 28
    .line 29
    invoke-static {p0}, Lb11;->B(Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    if-nez p0, :cond_0

    .line 34
    .line 35
    const-string p0, ""

    .line 36
    .line 37
    :cond_0
    invoke-static {p0}, Ld22;->g(Ljava/lang/String;)Ljava/lang/Integer;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    return-object p0

    .line 42
    :pswitch_2
    new-instance v0, Lun;

    .line 43
    .line 44
    new-instance v1, Llm;

    .line 45
    .line 46
    invoke-direct {v1}, Llm;-><init>()V

    .line 47
    .line 48
    .line 49
    const/4 v7, 0x1

    .line 50
    sget-object v8, Leo0;->o:Leo0;

    .line 51
    .line 52
    const v2, 0xc350

    .line 53
    .line 54
    .line 55
    const/16 v3, 0x3e8

    .line 56
    .line 57
    const v4, 0xc350

    .line 58
    .line 59
    .line 60
    const v5, 0xc350

    .line 61
    .line 62
    .line 63
    const/16 v6, 0x3e8

    .line 64
    .line 65
    invoke-direct/range {v0 .. v8}, Lun;-><init>(Llm;IIIIIZLjava/util/Map;)V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :pswitch_3
    const/16 p0, 0xc

    .line 70
    .line 71
    new-array p0, p0, [B

    .line 72
    .line 73
    sget-object v0, Lwn;->i:Ljava/util/Random;

    .line 74
    .line 75
    invoke-virtual {v0, p0}, Ljava/util/Random;->nextBytes([B)V

    .line 76
    .line 77
    .line 78
    const/16 v0, 0xa

    .line 79
    .line 80
    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    return-object p0

    .line 85
    :pswitch_4
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 86
    .line 87
    const/16 v0, 0x25

    .line 88
    .line 89
    if-le p0, v0, :cond_1

    .line 90
    .line 91
    const-string p0, "persist.audio.compressed_offload_implicit_aac"

    .line 92
    .line 93
    invoke-static {p0}, Lb11;->B(Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    const-string v0, "false"

    .line 98
    .line 99
    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    move-result p0

    .line 103
    if-eqz p0, :cond_1

    .line 104
    .line 105
    const/4 p0, 0x1

    .line 106
    goto :goto_0

    .line 107
    :cond_1
    const/4 p0, 0x0

    .line 108
    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    return-object p0

    .line 113
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
