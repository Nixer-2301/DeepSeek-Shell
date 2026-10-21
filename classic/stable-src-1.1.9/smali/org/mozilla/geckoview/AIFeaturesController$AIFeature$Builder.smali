.class Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final mId:Ljava/lang/String;

.field private mIsAllowed:Z

.field private mIsBlocked:Z

.field private mIsEnabled:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mId:Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mId:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic b(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsAllowed:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic c(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsBlocked:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic d(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsEnabled:Z

    .line 2
    .line 3
    return p0
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature;-><init>(Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;I)V

    .line 5
    .line 6
    .line 7
    return-object v0
.end method

.method public isAllowed(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsAllowed:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public isBlocked(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsBlocked:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public isEnabled(Z)Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/AIFeaturesController$AIFeature$Builder;->mIsEnabled:Z

    .line 2
    .line 3
    return-object p0
.end method
