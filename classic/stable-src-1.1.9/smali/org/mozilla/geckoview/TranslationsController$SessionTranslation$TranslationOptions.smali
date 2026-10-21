.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranslationOptions"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;
    }
.end annotation


# instance fields
.field public final downloadModel:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-boolean p1, p1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions$Builder;->mDownloadModel:Z

    .line 5
    .line 6
    iput-boolean p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;->downloadModel:Z

    .line 7
    .line 8
    return-void
.end method
