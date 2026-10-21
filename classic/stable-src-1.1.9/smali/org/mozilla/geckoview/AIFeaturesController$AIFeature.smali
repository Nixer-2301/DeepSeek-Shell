.class public Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/AIFeaturesController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AIFeature"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
    }
.end annotation


# instance fields
.field public final id:Ljava/lang/String;

.field public final isAllowed:Z

.field public final isBlocked:Z

.field public final isEnabled:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->id:Ljava/lang/String;

    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isEnabled:Z

    .line 32
    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isAllowed:Z

    .line 33
    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isBlocked:Z

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->a(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->id:Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->d(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isEnabled:Z

    .line 15
    .line 16
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->b(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    iput-boolean v0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isAllowed:Z

    .line 21
    .line 22
    invoke-static {p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->c(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    iput-boolean p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isBlocked:Z

    .line 27
    .line 28
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;-><init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)V

    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_0
    :try_start_0
    const-string v1, "featureId"

    .line 6
    .line 7
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    if-nez v1, :cond_1

    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_1
    new-instance v2, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    .line 15
    .line 16
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const-string v1, "isEnabled"

    .line 20
    .line 21
    const/4 v3, 0x0

    .line 22
    invoke-virtual {p0, v1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->isEnabled(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    const-string v2, "isAllowed"

    .line 31
    .line 32
    invoke-virtual {p0, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->isAllowed(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    const-string v2, "isBlocked"

    .line 41
    .line 42
    invoke-virtual {p0, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->isBlocked(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-virtual {p0}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->build()Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;

    .line 51
    .line 52
    .line 53
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    return-object p0

    .line 55
    :catch_0
    move-exception p0

    .line 56
    new-instance v1, Ljava/lang/StringBuilder;

    .line 57
    .line 58
    const-string v2, "Could not deserialize AIFeature object: "

    .line 59
    .line 60
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    const-string v1, "AIFeaturesController"

    .line 71
    .line 72
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    .line 74
    .line 75
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "AIFeature { id="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->id:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", isEnabled="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-boolean v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isEnabled:Z

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", isAllowed="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-boolean v1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isAllowed:Z

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, ", isBlocked="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-boolean p0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;->isBlocked:Z

    .line 39
    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string p0, " }"

    .line 44
    .line 45
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method
