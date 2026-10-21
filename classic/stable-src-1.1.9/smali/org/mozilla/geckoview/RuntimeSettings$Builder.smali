.class public abstract Lorg/mozilla/geckoview/RuntimeSettings$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/RuntimeSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Settings:",
        "Lorg/mozilla/geckoview/RuntimeSettings;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final mSettings:Lorg/mozilla/geckoview/RuntimeSettings;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TSettings;"
        }
    .end annotation
.end field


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
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->newSettings(Lorg/mozilla/geckoview/RuntimeSettings;)Lorg/mozilla/geckoview/RuntimeSettings;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->mSettings:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/RuntimeSettings;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TSettings;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->mSettings:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->newSettings(Lorg/mozilla/geckoview/RuntimeSettings;)Lorg/mozilla/geckoview/RuntimeSettings;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getSettings()Lorg/mozilla/geckoview/RuntimeSettings;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TSettings;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Builder;->mSettings:Lorg/mozilla/geckoview/RuntimeSettings;

    .line 2
    .line 3
    return-object p0
.end method

.method public abstract newSettings(Lorg/mozilla/geckoview/RuntimeSettings;)Lorg/mozilla/geckoview/RuntimeSettings;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TSettings;)TSettings;"
        }
    .end annotation
.end method
