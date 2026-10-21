.class public Lorg/mozilla/gecko/util/ImageDecoder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static a:Lorg/mozilla/gecko/util/ImageDecoder;


# direct methods
.method private static native nativeDecode(Ljava/lang/String;ILorg/mozilla/geckoview/GeckoResult;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method


# virtual methods
.method public final a(ILjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 7

    .line 1
    if-eqz p2, :cond_1

    .line 2
    .line 3
    new-instance v5, Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    invoke-direct {v5}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 6
    .line 7
    .line 8
    sget-object v6, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 9
    .line 10
    invoke-static {v6}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    invoke-static {p2, p1, v5}, Lorg/mozilla/gecko/util/ImageDecoder;->nativeDecode(Ljava/lang/String;ILorg/mozilla/geckoview/GeckoResult;)V

    .line 17
    .line 18
    .line 19
    return-object v5

    .line 20
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    const-class v4, Lorg/mozilla/geckoview/GeckoResult;

    .line 25
    .line 26
    const-class v0, Ljava/lang/String;

    .line 27
    .line 28
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 29
    .line 30
    move-object v1, p2

    .line 31
    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    const-string p2, "nativeDecode"

    .line 36
    .line 37
    invoke-static {v6, p0, p2, p1}, Lorg/mozilla/gecko/GeckoThread;->i(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    return-object v5

    .line 41
    :cond_1
    const-string p0, "Uri cannot be null"

    .line 42
    .line 43
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    const/4 p0, 0x0

    .line 47
    return-object p0
.end method
