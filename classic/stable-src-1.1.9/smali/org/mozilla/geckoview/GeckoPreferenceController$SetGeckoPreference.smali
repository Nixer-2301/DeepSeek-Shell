.class public Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoPreferenceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SetGeckoPreference"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final branch:I

.field public final pref:Ljava/lang/String;

.field public final type:I

.field public final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/Object;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;II)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->pref:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->value:Ljava/lang/Object;

    .line 7
    .line 8
    iput p3, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->branch:I

    .line 9
    .line 10
    iput p4, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->type:I

    .line 11
    .line 12
    return-void
.end method

.method public static setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    .line 2
    .line 3
    const/16 v1, 0x80

    .line 4
    .line 5
    invoke-direct {v0, p0, p1, p2, v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;-><init>(Ljava/lang/String;Ljava/lang/Object;II)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public static setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    .line 2
    .line 3
    const/16 v1, 0x40

    .line 4
    .line 5
    invoke-direct {v0, p0, p1, p2, v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;-><init>(Ljava/lang/String;Ljava/lang/Object;II)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public static setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    .line 2
    .line 3
    const/16 v1, 0x20

    .line 4
    .line 5
    invoke-direct {v0, p0, p1, p2, v1}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;-><init>(Ljava/lang/String;Ljava/lang/Object;II)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method


# virtual methods
.method public toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 6

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "pref"

    .line 8
    .line 9
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->pref:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iget v1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->branch:I

    .line 15
    .line 16
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController;->toBranchString(I)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "branch"

    .line 21
    .line 22
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const-string v1, "type"

    .line 26
    .line 27
    iget v2, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->type:I

    .line 28
    .line 29
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 30
    .line 31
    .line 32
    iget v1, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->type:I

    .line 33
    .line 34
    const/4 v2, 0x0

    .line 35
    const-string v3, "value"

    .line 36
    .line 37
    if-eqz v1, :cond_3

    .line 38
    .line 39
    const/16 v4, 0x20

    .line 40
    .line 41
    if-eq v1, v4, :cond_2

    .line 42
    .line 43
    const/16 v4, 0x40

    .line 44
    .line 45
    iget-object v5, v0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 46
    .line 47
    if-eq v1, v4, :cond_1

    .line 48
    .line 49
    const/16 v4, 0x80

    .line 50
    .line 51
    if-eq v1, v4, :cond_0

    .line 52
    .line 53
    invoke-virtual {v0, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-object v0

    .line 57
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->value:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast p0, Ljava/lang/Boolean;

    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 62
    .line 63
    .line 64
    invoke-virtual {v5, v3, p0}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    return-object v0

    .line 68
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->value:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast p0, Ljava/lang/Integer;

    .line 71
    .line 72
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 73
    .line 74
    .line 75
    invoke-virtual {v5, v3, p0}, Lvs0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    return-object v0

    .line 79
    :cond_2
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->value:Ljava/lang/Object;

    .line 80
    .line 81
    check-cast p0, Ljava/lang/String;

    .line 82
    .line 83
    invoke-virtual {v0, v3, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    return-object v0

    .line 87
    :cond_3
    invoke-virtual {v0, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    return-object v0
.end method
