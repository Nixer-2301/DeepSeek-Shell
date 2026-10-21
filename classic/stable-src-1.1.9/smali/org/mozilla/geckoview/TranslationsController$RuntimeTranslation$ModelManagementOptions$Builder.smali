.class public Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field mLanguage:Ljava/lang/String;

.field mOperation:Ljava/lang/String;

.field mOperationLevel:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mLanguage:Ljava/lang/String;

    .line 6
    .line 7
    const-string v0, "all"

    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperationLevel:Ljava/lang/String;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;-><init>(Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public languageToManage(Ljava/lang/String;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mLanguage:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public operation(Ljava/lang/String;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperation:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public operationLevel(Ljava/lang/String;)Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperationLevel:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
