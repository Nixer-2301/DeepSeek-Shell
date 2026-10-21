.class public Lorg/mozilla/geckoview/PageExtractionController$ContentParams;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PageExtractionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContentParams"
.end annotation


# instance fields
.field public final removeBoilerplate:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;->removeBoilerplate:Z

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "removeBoilerplate"

    .line 8
    .line 9
    iget-boolean p0, p0, Lorg/mozilla/geckoview/PageExtractionController$ContentParams;->removeBoilerplate:Z

    .line 10
    .line 11
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method
