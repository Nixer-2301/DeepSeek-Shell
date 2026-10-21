.class public Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SelectField"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;
    }
.end annotation


# instance fields
.field public final defaultValue:Ljava/lang/String;

.field private final mId:Ljava/lang/String;

.field private final mLocalizationKey:Ljava/lang/String;

.field public final options:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->mId:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->mLocalizationKey:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->defaultValue:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->options:Ljava/util/List;

    .line 11
    .line 12
    return-void
.end method

.method public static bridge synthetic b(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;
    .locals 7

    .line 1
    const-string v0, "fieldId"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    const-string v2, "l10nId"

    .line 9
    .line 10
    invoke-virtual {p0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    const-string v2, "value"

    .line 15
    .line 16
    const-string v3, ""

    .line 17
    .line 18
    invoke-virtual {p0, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    new-instance v3, Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 25
    .line 26
    .line 27
    const-string v4, "options"

    .line 28
    .line 29
    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    const/4 v4, 0x0

    .line 34
    if-nez p0, :cond_0

    .line 35
    .line 36
    new-array p0, v4, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 37
    .line 38
    :cond_0
    array-length v5, p0

    .line 39
    :goto_0
    if-ge v4, v5, :cond_1

    .line 40
    .line 41
    aget-object v6, p0, v4

    .line 42
    .line 43
    invoke-static {v6}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;->a(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField$Option;

    .line 44
    .line 45
    .line 46
    move-result-object v6

    .line 47
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    add-int/lit8 v4, v4, 0x1

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    new-instance p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;

    .line 54
    .line 55
    invoke-direct {p0, v0, v1, v2, v3}, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 56
    .line 57
    .line 58
    return-object p0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->mId:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getLocalizationKey()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/Autocomplete$AddressStructure$Field$SelectField;->mLocalizationKey:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
