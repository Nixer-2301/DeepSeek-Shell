.class public Lorg/mozilla/geckoview/IPProtectionController$ProxyState;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProxyState"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/IPProtectionController$ProxyState$Code;
    }
.end annotation


# static fields
.field public static final ACTIVATING:I = 0x2

.field public static final ACTIVE:I = 0x3

.field public static final ERROR:I = 0x4

.field public static final NOT_READY:I = 0x0

.field public static final PAUSED:I = 0x5

.field public static final READY:I = 0x1


# instance fields
.field public final errorType:Ljava/lang/String;

.field public final state:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;->state:I

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;->errorType:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "state"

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
    invoke-static {v0}, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;->parseCode(Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    iput v0, p0, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;->state:I

    .line 16
    .line 17
    const-string v0, "errorType"

    .line 18
    .line 19
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;->errorType:Ljava/lang/String;

    .line 24
    .line 25
    return-void
.end method

.method private static parseCode(Ljava/lang/String;)I
    .locals 8

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/4 v1, 0x5

    .line 9
    const/4 v2, 0x4

    .line 10
    const/4 v3, 0x3

    .line 11
    const/4 v4, 0x2

    .line 12
    const/4 v5, 0x1

    .line 13
    const/4 v6, 0x0

    .line 14
    const/4 v7, -0x1

    .line 15
    sparse-switch v0, :sswitch_data_0

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :sswitch_0
    const-string v0, "activating"

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-nez v0, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    move v7, v1

    .line 29
    goto :goto_0

    .line 30
    :sswitch_1
    const-string v0, "not-ready"

    .line 31
    .line 32
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-nez v0, :cond_1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    move v7, v2

    .line 40
    goto :goto_0

    .line 41
    :sswitch_2
    const-string v0, "ready"

    .line 42
    .line 43
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-nez v0, :cond_2

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_2
    move v7, v3

    .line 51
    goto :goto_0

    .line 52
    :sswitch_3
    const-string v0, "error"

    .line 53
    .line 54
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-nez v0, :cond_3

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_3
    move v7, v4

    .line 62
    goto :goto_0

    .line 63
    :sswitch_4
    const-string v0, "paused"

    .line 64
    .line 65
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    if-nez v0, :cond_4

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_4
    move v7, v5

    .line 73
    goto :goto_0

    .line 74
    :sswitch_5
    const-string v0, "active"

    .line 75
    .line 76
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-nez v0, :cond_5

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_5
    move v7, v6

    .line 84
    :goto_0
    packed-switch v7, :pswitch_data_0

    .line 85
    .line 86
    .line 87
    const-string v0, "Unknown proxy state: "

    .line 88
    .line 89
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    return v6

    .line 97
    :pswitch_0
    return v4

    .line 98
    :pswitch_1
    return v6

    .line 99
    :pswitch_2
    return v5

    .line 100
    :pswitch_3
    return v2

    .line 101
    :pswitch_4
    return v1

    .line 102
    :pswitch_5
    return v3

    .line 103
    :sswitch_data_0
    .sparse-switch
        -0x54d080fa -> :sswitch_5
        -0x3b5366d2 -> :sswitch_4
        0x5c4d208 -> :sswitch_3
        0x675d9a3 -> :sswitch_2
        0xb9cee29 -> :sswitch_1
        0x79aa80f0 -> :sswitch_0
    .end sparse-switch

    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
