.class public Lorg/mozilla/geckoview/Autocomplete$Address;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Address"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$Address$Builder;
    }
.end annotation


# static fields
.field private static final ADDITIONAL_NAME_KEY:Ljava/lang/String; = "additionalName"

.field private static final ADDRESS_LEVEL1_KEY:Ljava/lang/String; = "addressLevel1"

.field private static final ADDRESS_LEVEL2_KEY:Ljava/lang/String; = "addressLevel2"

.field private static final ADDRESS_LEVEL3_KEY:Ljava/lang/String; = "addressLevel3"

.field private static final COUNTRY_KEY:Ljava/lang/String; = "country"

.field private static final EMAIL_KEY:Ljava/lang/String; = "email"

.field private static final FAMILY_NAME_KEY:Ljava/lang/String; = "familyName"

.field private static final GIVEN_NAME_KEY:Ljava/lang/String; = "givenName"

.field private static final GUID_KEY:Ljava/lang/String; = "guid"

.field private static final NAME_KEY:Ljava/lang/String; = "name"

.field private static final ORGANIZATION_KEY:Ljava/lang/String; = "organization"

.field private static final POSTAL_CODE_KEY:Ljava/lang/String; = "postalCode"

.field private static final STREET_ADDRESS_KEY:Ljava/lang/String; = "streetAddress"

.field private static final TEL_KEY:Ljava/lang/String; = "tel"

.field private static final bundleCapacity:B = 0xet


# instance fields
.field public final additionalName:Ljava/lang/String;

.field public final addressLevel1:Ljava/lang/String;

.field public final addressLevel2:Ljava/lang/String;

.field public final addressLevel3:Ljava/lang/String;

.field public final country:Ljava/lang/String;

.field public final email:Ljava/lang/String;

.field public final familyName:Ljava/lang/String;

.field public final givenName:Ljava/lang/String;

.field public final guid:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final organization:Ljava/lang/String;

.field public final postalCode:Ljava/lang/String;

.field public final streetAddress:Ljava/lang/String;

.field public final tel:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 121
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->guid:Ljava/lang/String;

    .line 122
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->name:Ljava/lang/String;

    .line 123
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->givenName:Ljava/lang/String;

    .line 124
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->additionalName:Ljava/lang/String;

    .line 125
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->familyName:Ljava/lang/String;

    .line 126
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->organization:Ljava/lang/String;

    .line 127
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->streetAddress:Ljava/lang/String;

    .line 128
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel1:Ljava/lang/String;

    .line 129
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel2:Ljava/lang/String;

    .line 130
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel3:Ljava/lang/String;

    .line 131
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->postalCode:Ljava/lang/String;

    .line 132
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->country:Ljava/lang/String;

    .line 133
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->tel:Ljava/lang/String;

    .line 134
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->email:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "guid"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->guid:Ljava/lang/String;

    .line 12
    .line 13
    const-string v0, "name"

    .line 14
    .line 15
    const-string v1, ""

    .line 16
    .line 17
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->name:Ljava/lang/String;

    .line 22
    .line 23
    const-string v0, "givenName"

    .line 24
    .line 25
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->givenName:Ljava/lang/String;

    .line 30
    .line 31
    const-string v0, "additionalName"

    .line 32
    .line 33
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->additionalName:Ljava/lang/String;

    .line 38
    .line 39
    const-string v0, "familyName"

    .line 40
    .line 41
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->familyName:Ljava/lang/String;

    .line 46
    .line 47
    const-string v0, "organization"

    .line 48
    .line 49
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->organization:Ljava/lang/String;

    .line 54
    .line 55
    const-string v0, "streetAddress"

    .line 56
    .line 57
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->streetAddress:Ljava/lang/String;

    .line 62
    .line 63
    const-string v0, "addressLevel1"

    .line 64
    .line 65
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel1:Ljava/lang/String;

    .line 70
    .line 71
    const-string v0, "addressLevel2"

    .line 72
    .line 73
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel2:Ljava/lang/String;

    .line 78
    .line 79
    const-string v0, "addressLevel3"

    .line 80
    .line 81
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel3:Ljava/lang/String;

    .line 86
    .line 87
    const-string v0, "postalCode"

    .line 88
    .line 89
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->postalCode:Ljava/lang/String;

    .line 94
    .line 95
    const-string v0, "country"

    .line 96
    .line 97
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->country:Ljava/lang/String;

    .line 102
    .line 103
    const-string v0, "tel"

    .line 104
    .line 105
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->tel:Ljava/lang/String;

    .line 110
    .line 111
    const-string v0, "email"

    .line 112
    .line 113
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->email:Ljava/lang/String;

    .line 118
    .line 119
    return-void
.end method


# virtual methods
.method public toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/16 v1, 0xe

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 6
    .line 7
    .line 8
    const-string v1, "guid"

    .line 9
    .line 10
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->guid:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string v1, "name"

    .line 16
    .line 17
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->name:Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    const-string v1, "givenName"

    .line 23
    .line 24
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->givenName:Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const-string v1, "additionalName"

    .line 30
    .line 31
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->additionalName:Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    const-string v1, "familyName"

    .line 37
    .line 38
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->familyName:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    const-string v1, "organization"

    .line 44
    .line 45
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->organization:Ljava/lang/String;

    .line 46
    .line 47
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    const-string v1, "streetAddress"

    .line 51
    .line 52
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->streetAddress:Ljava/lang/String;

    .line 53
    .line 54
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    const-string v1, "addressLevel1"

    .line 58
    .line 59
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel1:Ljava/lang/String;

    .line 60
    .line 61
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    const-string v1, "addressLevel2"

    .line 65
    .line 66
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel2:Ljava/lang/String;

    .line 67
    .line 68
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    const-string v1, "addressLevel3"

    .line 72
    .line 73
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel3:Ljava/lang/String;

    .line 74
    .line 75
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    const-string v1, "postalCode"

    .line 79
    .line 80
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->postalCode:Ljava/lang/String;

    .line 81
    .line 82
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    const-string v1, "country"

    .line 86
    .line 87
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->country:Ljava/lang/String;

    .line 88
    .line 89
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    const-string v1, "tel"

    .line 93
    .line 94
    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->tel:Ljava/lang/String;

    .line 95
    .line 96
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    const-string v1, "email"

    .line 100
    .line 101
    iget-object p0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->email:Ljava/lang/String;

    .line 102
    .line 103
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Address {guid="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->guid:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", givenName="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->givenName:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", additionalName="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->additionalName:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, ", familyName="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->familyName:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v1, ", organization="

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->organization:Ljava/lang/String;

    .line 49
    .line 50
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v1, ", streetAddress="

    .line 54
    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->streetAddress:Ljava/lang/String;

    .line 59
    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    const-string v1, ", addressLevel1="

    .line 64
    .line 65
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel1:Ljava/lang/String;

    .line 69
    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    const-string v1, ", addressLevel2="

    .line 74
    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel2:Ljava/lang/String;

    .line 79
    .line 80
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    const-string v1, ", addressLevel3="

    .line 84
    .line 85
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->addressLevel3:Ljava/lang/String;

    .line 89
    .line 90
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    const-string v1, ", postalCode="

    .line 94
    .line 95
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->postalCode:Ljava/lang/String;

    .line 99
    .line 100
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    .line 102
    .line 103
    const-string v1, ", country="

    .line 104
    .line 105
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->country:Ljava/lang/String;

    .line 109
    .line 110
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    const-string v1, ", tel="

    .line 114
    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    iget-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->tel:Ljava/lang/String;

    .line 119
    .line 120
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    const-string v1, ", email="

    .line 124
    .line 125
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    iget-object p0, p0, Lorg/mozilla/geckoview/Autocomplete$Address;->email:Ljava/lang/String;

    .line 129
    .line 130
    const-string v1, "}"

    .line 131
    .line 132
    invoke-static {v0, p0, v1}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    return-object p0
.end method
