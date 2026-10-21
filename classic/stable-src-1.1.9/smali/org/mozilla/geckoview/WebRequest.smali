.class public Lorg/mozilla/geckoview/WebRequest;
.super Lorg/mozilla/geckoview/WebMessage;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebRequest$Builder;,
        Lorg/mozilla/geckoview/WebRequest$CacheMode;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field public static final CACHE_MODE_DEFAULT:I = 0x1

.field static final CACHE_MODE_FIRST:I = 0x1

.field public static final CACHE_MODE_FORCE_CACHE:I = 0x5

.field static final CACHE_MODE_LAST:I = 0x6

.field public static final CACHE_MODE_NO_CACHE:I = 0x4

.field public static final CACHE_MODE_NO_STORE:I = 0x2

.field public static final CACHE_MODE_ONLY_IF_CACHED:I = 0x6

.field public static final CACHE_MODE_RELOAD:I = 0x3


# instance fields
.field public final beConservative:Z

.field public final body:Ljava/nio/ByteBuffer;

.field public final cacheMode:I

.field public final method:Ljava/lang/String;

.field public final referrer:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 35
    new-instance v0, Lorg/mozilla/geckoview/WebRequest$Builder;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebRequest$Builder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/WebRequest;-><init>(Lorg/mozilla/geckoview/WebRequest$Builder;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/WebRequest$Builder;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebMessage;-><init>(Lorg/mozilla/geckoview/WebMessage$Builder;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lorg/mozilla/geckoview/WebRequest$Builder;->mMethod:Ljava/lang/String;

    .line 5
    .line 6
    iput-object v0, p0, Lorg/mozilla/geckoview/WebRequest;->method:Ljava/lang/String;

    .line 7
    .line 8
    iget v0, p1, Lorg/mozilla/geckoview/WebRequest$Builder;->mCacheMode:I

    .line 9
    .line 10
    iput v0, p0, Lorg/mozilla/geckoview/WebRequest;->cacheMode:I

    .line 11
    .line 12
    iget-object v0, p1, Lorg/mozilla/geckoview/WebRequest$Builder;->mReferrer:Ljava/lang/String;

    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/WebRequest;->referrer:Ljava/lang/String;

    .line 15
    .line 16
    iget-boolean v0, p1, Lorg/mozilla/geckoview/WebRequest$Builder;->mBeConservative:Z

    .line 17
    .line 18
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebRequest;->beConservative:Z

    .line 19
    .line 20
    iget-object p1, p1, Lorg/mozilla/geckoview/WebMessage$Builder;->mBody:Ljava/nio/ByteBuffer;

    .line 21
    .line 22
    if-eqz p1, :cond_0

    .line 23
    .line 24
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    iput-object p1, p0, Lorg/mozilla/geckoview/WebRequest;->body:Ljava/nio/ByteBuffer;

    .line 29
    .line 30
    return-void

    .line 31
    :cond_0
    const/4 p1, 0x0

    .line 32
    iput-object p1, p0, Lorg/mozilla/geckoview/WebRequest;->body:Ljava/nio/ByteBuffer;

    .line 33
    .line 34
    return-void
.end method
