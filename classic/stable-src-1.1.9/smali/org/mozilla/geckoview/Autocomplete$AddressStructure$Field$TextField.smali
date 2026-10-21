.class public final Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TextField"
.end annotation


# instance fields
.field private final mId:Ljava/lang/String;

.field private final mLocalizationKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;->mId:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;->mLocalizationKey:Ljava/lang/String;

    .line 7
    .line 8
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;

    .line 2
    .line 3
    const-string v1, "fieldId"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-virtual {p0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const-string v3, "l10nId"

    .line 11
    .line 12
    invoke-virtual {p0, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-direct {v0, v1, p0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    return-object v0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;->mId:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getLocalizationKey()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$TextField;->mLocalizationKey:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
