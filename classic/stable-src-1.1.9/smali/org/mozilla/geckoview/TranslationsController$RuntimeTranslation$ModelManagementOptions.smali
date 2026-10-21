.class public Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ModelManagementOptions"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;
    }
.end annotation


# instance fields
.field public final language:Ljava/lang/String;

.field public final operation:Ljava/lang/String;

.field public final operationLevel:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mLanguage:Ljava/lang/String;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->language:Ljava/lang/String;

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->language:Ljava/lang/String;

    .line 18
    .line 19
    :goto_0
    iget-object v0, p1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperation:Ljava/lang/String;

    .line 20
    .line 21
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    iput-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->operation:Ljava/lang/String;

    .line 28
    .line 29
    iget-object p1, p1, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions$Builder;->mOperationLevel:Ljava/lang/String;

    .line 30
    .line 31
    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->operationLevel:Ljava/lang/String;

    .line 36
    .line 37
    return-void
.end method


# virtual methods
.method public toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->language:Ljava/lang/String;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    const-string v2, "language"

    .line 12
    .line 13
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->operation:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    const-string v2, "operation"

    .line 23
    .line 24
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation$ModelManagementOptions;->operationLevel:Ljava/lang/String;

    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/lang/String;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    const-string v1, "operationLevel"

    .line 34
    .line 35
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    return-object v0
.end method
