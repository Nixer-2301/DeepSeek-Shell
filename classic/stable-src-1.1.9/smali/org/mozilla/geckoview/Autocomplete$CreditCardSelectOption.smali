.class public Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;
.super Lorg/mozilla/geckoview/Autocomplete$SelectOption;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CreditCardSelectOption"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption$Hint;,
        Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption$CreditCardSelectHint;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/Autocomplete$SelectOption<",
        "Lorg/mozilla/geckoview/Autocomplete$CreditCard;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;-><init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;I)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;I)V
    .locals 0

    .line 6
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/Autocomplete$SelectOption;-><init>(Ljava/lang/Object;I)V

    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;
    .locals 3

    .line 1
    const-string v0, "hint"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    new-instance v1, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    .line 9
    .line 10
    const-string v2, "value"

    .line 11
    .line 12
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 17
    .line 18
    .line 19
    new-instance p0, Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;

    .line 20
    .line 21
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/Autocomplete$CreditCardSelectOption;-><init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;I)V

    .line 22
    .line 23
    .line 24
    return-object p0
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
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Option;->value:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    .line 10
    .line 11
    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    const-string v2, "value"

    .line 16
    .line 17
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 18
    .line 19
    .line 20
    const-string v1, "hint"

    .line 21
    .line 22
    iget p0, p0, Lorg/mozilla/geckoview/Autocomplete$Option;->hint:I

    .line 23
    .line 24
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 25
    .line 26
    .line 27
    return-object v0
.end method
