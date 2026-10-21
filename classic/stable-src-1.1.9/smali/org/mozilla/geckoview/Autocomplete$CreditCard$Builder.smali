.class public Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$CreditCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final mBundle:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    const/4 v1, 0x7

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/geckoview/Autocomplete$CreditCard;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public expirationMonth(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const-string v1, "expMonth"

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public expirationYear(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const-string v1, "expYear"

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public guid(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const-string v1, "guid"

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public name(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const-string v1, "name"

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method

.method public number(Ljava/lang/String;)Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$CreditCard$Builder;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const-string v1, "number"

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method
