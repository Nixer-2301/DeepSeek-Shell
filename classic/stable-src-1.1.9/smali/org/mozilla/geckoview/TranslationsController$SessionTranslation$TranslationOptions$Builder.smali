.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field mDownloadModel:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;->mDownloadModel:Z

    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;-><init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public downloadModel(Z)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;->mDownloadModel:Z

    .line 2
    .line 3
    return-object p0
.end method
