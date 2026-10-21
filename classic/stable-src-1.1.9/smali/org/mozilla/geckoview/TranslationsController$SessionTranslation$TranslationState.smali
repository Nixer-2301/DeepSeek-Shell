.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TranslationState"
.end annotation


# instance fields
.field public final detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

.field public final error:Ljava/lang/String;

.field public final hasVisibleChange:Ljava/lang/Boolean;

.field public final isEngineReady:Ljava/lang/Boolean;

.field public final requestedTranslationPair:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->requestedTranslationPair:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->error:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->isEngineReady:Ljava/lang/Boolean;

    .line 11
    .line 12
    iput-object p5, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->hasVisibleChange:Ljava/lang/Boolean;

    .line 13
    .line 14
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_0
    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;

    .line 6
    .line 7
    const-string v2, "requestedLanguagePair"

    .line 8
    .line 9
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-static {v2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    const-string v3, "error"

    .line 18
    .line 19
    invoke-virtual {p0, v3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    const-string v0, "detectedLanguages"

    .line 24
    .line 25
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-static {v0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    const-string v0, "isEngineReady"

    .line 34
    .line 35
    const/4 v5, 0x0

    .line 36
    invoke-virtual {p0, v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    const-string v6, "hasVisibleChange"

    .line 45
    .line 46
    invoke-virtual {p0, v6, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 51
    .line 52
    .line 53
    move-result-object v6

    .line 54
    move-object v5, v0

    .line 55
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;-><init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    .line 56
    .line 57
    .line 58
    return-object v1
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "TranslationState {requestedTranslationPair="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->requestedTranslationPair:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", error=\'"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->error:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, "\', detectedLanguages="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->detectedLanguages:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, ", isEngineReady="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-object v1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->isEngineReady:Ljava/lang/Boolean;

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v1, ", hasVisibleChange="

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    iget-object p0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;->hasVisibleChange:Ljava/lang/Boolean;

    .line 49
    .line 50
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const/16 p0, 0x7d

    .line 54
    .line 55
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    return-object p0
.end method
