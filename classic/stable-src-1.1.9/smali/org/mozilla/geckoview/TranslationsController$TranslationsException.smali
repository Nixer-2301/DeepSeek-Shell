.class public Lorg/mozilla/geckoview/TranslationsController$TranslationsException;
.super Ljava/lang/Exception;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranslationsException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$TranslationsException$Code;
    }
.end annotation


# static fields
.field public static final ERROR_COULD_NOT_LOAD_LANGUAGES:I = -0x5

.field public static final ERROR_COULD_NOT_RESTORE:I = -0x4

.field public static final ERROR_COULD_NOT_TRANSLATE:I = -0x3

.field public static final ERROR_ENGINE_DEACTIVATED:I = -0xc

.field public static final ERROR_ENGINE_NOT_SUPPORTED:I = -0x2

.field public static final ERROR_LANGUAGE_NOT_SUPPORTED:I = -0x6

.field public static final ERROR_MODEL_COULD_NOT_DELETE:I = -0x8

.field public static final ERROR_MODEL_COULD_NOT_DOWNLOAD:I = -0x9

.field public static final ERROR_MODEL_COULD_NOT_RETRIEVE:I = -0x7

.field public static final ERROR_MODEL_DOWNLOAD_REQUIRED:I = -0xb

.field public static final ERROR_MODEL_LANGUAGE_REQUIRED:I = -0xa

.field public static final ERROR_UNKNOWN:I = -0x1


# instance fields
.field public final code:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->code:I

    .line 5
    .line 6
    return-void
.end method

.method public static isEngineDeactivated(Ljava/lang/Throwable;)Z
    .locals 1

    .line 1
    instance-of v0, p0, Lnt;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p0, Lnt;

    .line 6
    .line 7
    iget-object p0, p0, Lnt;->c:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    const-string v0, "No such JSWindowActor \'Translations\'"

    .line 14
    .line 15
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-eqz p0, :cond_0

    .line 20
    .line 21
    const/4 p0, 0x1

    .line 22
    return p0

    .line 23
    :cond_0
    const/4 p0, 0x0

    .line 24
    return p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "TranslationsException: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget p0, p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;->code:I

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method
