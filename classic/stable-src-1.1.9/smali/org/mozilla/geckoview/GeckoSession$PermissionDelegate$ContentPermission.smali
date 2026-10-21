.class public Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContentPermission"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission$Value;
    }
.end annotation


# static fields
.field public static final VALUE_ALLOW:I = 0x1

.field public static final VALUE_DENY:I = 0x2

.field public static final VALUE_PROMPT:I = 0x3


# instance fields
.field public final contextId:Ljava/lang/String;

.field private final mPrincipal:Ljava/lang/String;

.field private final mRequestId:Ljava/lang/String;

.field public final permission:I

.field public final privateMode:Z

.field public final thirdPartyOrigin:Ljava/lang/String;

.field public final uri:Ljava/lang/String;

.field public final value:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->uri:Ljava/lang/String;

    const/4 v1, 0x0

    .line 115
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    const/4 v2, 0x0

    .line 116
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->privateMode:Z

    .line 117
    iput v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    const/4 v2, 0x1

    .line 118
    iput v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->value:I

    .line 119
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mPrincipal:Ljava/lang/String;

    .line 120
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->contextId:Ljava/lang/String;

    .line 121
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mRequestId:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(ILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 122
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "uri"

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
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->uri:Ljava/lang/String;

    .line 12
    .line 13
    const-string v0, "principal"

    .line 14
    .line 15
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mPrincipal:Ljava/lang/String;

    .line 20
    .line 21
    const-string v0, "privateMode"

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    invoke-virtual {p1, v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->privateMode:Z

    .line 29
    .line 30
    const-string v0, "requestId"

    .line 31
    .line 32
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mRequestId:Ljava/lang/String;

    .line 37
    .line 38
    const-string v0, "perm"

    .line 39
    .line 40
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->convertType(Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    iput v3, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    .line 49
    .line 50
    const-string v3, "3rdPartyStorage^"

    .line 51
    .line 52
    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 53
    .line 54
    .line 55
    move-result v3

    .line 56
    if-eqz v3, :cond_0

    .line 57
    .line 58
    const/16 v3, 0x10

    .line 59
    .line 60
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_0
    const-string v3, "3rdPartyFrameStorage^"

    .line 68
    .line 69
    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-eqz v3, :cond_1

    .line 74
    .line 75
    const/16 v3, 0x15

    .line 76
    .line 77
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    .line 82
    .line 83
    goto :goto_0

    .line 84
    :cond_1
    const-string v0, "thirdPartyOrigin"

    .line 85
    .line 86
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    .line 91
    .line 92
    :goto_0
    const-string v0, "value"

    .line 93
    .line 94
    invoke-virtual {p1, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 95
    .line 96
    .line 97
    move-result v0

    .line 98
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->value:I

    .line 99
    .line 100
    const-string v0, "contextId"

    .line 101
    .line 102
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    invoke-static {p1}, Lorg/mozilla/geckoview/StorageController;->retrieveUnsafeSessionContextId(Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->contextId:Ljava/lang/String;

    .line 111
    .line 112
    return-void
.end method

.method private static convertType(Ljava/lang/String;)I
    .locals 1

    .line 1
    const-string v0, "geolocation"

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    :cond_0
    const-string v0, "desktop-notification"

    .line 12
    .line 13
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    const/4 p0, 0x1

    .line 20
    return p0

    .line 21
    :cond_1
    const-string v0, "persistent-storage"

    .line 22
    .line 23
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_2

    .line 28
    .line 29
    const/4 p0, 0x2

    .line 30
    return p0

    .line 31
    :cond_2
    const-string v0, "xr"

    .line 32
    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-eqz v0, :cond_3

    .line 38
    .line 39
    const/4 p0, 0x3

    .line 40
    return p0

    .line 41
    :cond_3
    const-string v0, "autoplay-media-inaudible"

    .line 42
    .line 43
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-eqz v0, :cond_4

    .line 48
    .line 49
    const/4 p0, 0x4

    .line 50
    return p0

    .line 51
    :cond_4
    const-string v0, "autoplay-media-audible"

    .line 52
    .line 53
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    if-eqz v0, :cond_5

    .line 58
    .line 59
    const/4 p0, 0x5

    .line 60
    return p0

    .line 61
    :cond_5
    const-string v0, "media-key-system-access"

    .line 62
    .line 63
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-eqz v0, :cond_6

    .line 68
    .line 69
    const/4 p0, 0x6

    .line 70
    return p0

    .line 71
    :cond_6
    const-string v0, "trackingprotection"

    .line 72
    .line 73
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-nez v0, :cond_c

    .line 78
    .line 79
    const-string v0, "trackingprotection-pb"

    .line 80
    .line 81
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    if-eqz v0, :cond_7

    .line 86
    .line 87
    goto :goto_1

    .line 88
    :cond_7
    const-string v0, "storage-access"

    .line 89
    .line 90
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-nez v0, :cond_b

    .line 95
    .line 96
    const-string v0, "3rdPartyStorage^"

    .line 97
    .line 98
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    if-nez v0, :cond_b

    .line 103
    .line 104
    const-string v0, "3rdPartyFrameStorage^"

    .line 105
    .line 106
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    if-eqz v0, :cond_8

    .line 111
    .line 112
    goto :goto_0

    .line 113
    :cond_8
    const-string v0, "loopback-network"

    .line 114
    .line 115
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    if-eqz v0, :cond_9

    .line 120
    .line 121
    const/16 p0, 0x9

    .line 122
    .line 123
    return p0

    .line 124
    :cond_9
    const-string v0, "local-network"

    .line 125
    .line 126
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    move-result p0

    .line 130
    if-eqz p0, :cond_a

    .line 131
    .line 132
    const/16 p0, 0xa

    .line 133
    .line 134
    return p0

    .line 135
    :cond_a
    const/4 p0, -0x1

    .line 136
    return p0

    .line 137
    :cond_b
    :goto_0
    const/16 p0, 0x8

    .line 138
    .line 139
    return p0

    .line 140
    :cond_c
    :goto_1
    const/4 p0, 0x7

    .line 141
    return p0
.end method

.method public static convertType(IZ)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    .line 142
    const-string p0, ""

    return-object p0

    .line 143
    :pswitch_0
    const-string p0, "local-network"

    return-object p0

    .line 144
    :pswitch_1
    const-string p0, "loopback-network"

    return-object p0

    .line 145
    :pswitch_2
    const-string p0, "storage-access"

    return-object p0

    :pswitch_3
    if-eqz p1, :cond_0

    .line 146
    const-string p0, "trackingprotection-pb"

    return-object p0

    :cond_0
    const-string p0, "trackingprotection"

    return-object p0

    .line 147
    :pswitch_4
    const-string p0, "media-key-system-access"

    return-object p0

    .line 148
    :pswitch_5
    const-string p0, "autoplay-media-audible"

    return-object p0

    .line 149
    :pswitch_6
    const-string p0, "autoplay-media-inaudible"

    return-object p0

    .line 150
    :pswitch_7
    const-string p0, "xr"

    return-object p0

    .line 151
    :pswitch_8
    const-string p0, "persistent-storage"

    return-object p0

    .line 152
    :pswitch_9
    const-string p0, "desktop-notification"

    return-object p0

    .line 153
    :pswitch_a
    const-string p0, "geolocation"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static fromBundleArray([Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    goto :goto_2

    .line 9
    :cond_0
    array-length v1, p0

    .line 10
    const/4 v2, 0x0

    .line 11
    :goto_0
    if-ge v2, v1, :cond_3

    .line 12
    .line 13
    aget-object v3, p0, v2

    .line 14
    .line 15
    new-instance v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;

    .line 16
    .line 17
    invoke-direct {v4, v3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 18
    .line 19
    .line 20
    iget v3, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    .line 21
    .line 22
    const/4 v5, -0x1

    .line 23
    if-eq v3, v5, :cond_2

    .line 24
    .line 25
    iget v3, v4, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->value:I

    .line 26
    .line 27
    const/4 v5, 0x1

    .line 28
    if-lt v3, v5, :cond_2

    .line 29
    .line 30
    const/4 v5, 0x3

    .line 31
    if-le v3, v5, :cond_1

    .line 32
    .line 33
    goto :goto_1

    .line 34
    :cond_1
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_3
    :goto_2
    return-object v0
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;
    .locals 2

    .line 1
    :try_start_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;

    .line 2
    .line 3
    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->b(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8
    .line 9
    .line 10
    return-object v0

    .line 11
    :catch_0
    move-exception p0

    .line 12
    const-string v0, "GeckoSession"

    .line 13
    .line 14
    const-string v1, "Failed to create ContentPermission; invalid JSONObject."

    .line 15
    .line 16
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    return-object p0
.end method


# virtual methods
.method public notifyShown()V
    .locals 2
    .annotation build Lorg/mozilla/geckoview/ExperimentalGeckoViewApi;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mRequestId:Ljava/lang/String;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v1, "Tried to notify the engine that a permission of type "

    .line 8
    .line 9
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string p0, " was shown, but found no request id generated. This is an unexpected state."

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const-string v0, "GeckoSession"

    .line 27
    .line 28
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 33
    .line 34
    const/4 v1, 0x1

    .line 35
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 36
    .line 37
    .line 38
    const-string v1, "requestId"

    .line 39
    .line 40
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mRequestId:Ljava/lang/String;

    .line 41
    .line 42
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    const-string v1, "GeckoView:ContentPermissionShown"

    .line 50
    .line 51
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 52
    .line 53
    .line 54
    return-void
.end method

.method public toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x7

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "uri"

    .line 8
    .line 9
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->uri:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v1, "thirdPartyOrigin"

    .line 15
    .line 16
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->thirdPartyOrigin:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const-string v1, "principal"

    .line 22
    .line 23
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->mPrincipal:Ljava/lang/String;

    .line 24
    .line 25
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    const-string v1, "privateMode"

    .line 29
    .line 30
    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->privateMode:Z

    .line 31
    .line 32
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 33
    .line 34
    .line 35
    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->permission:I

    .line 36
    .line 37
    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->privateMode:Z

    .line 38
    .line 39
    invoke-static {v1, v2}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->convertType(IZ)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    const-string v2, "perm"

    .line 44
    .line 45
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const-string v1, "value"

    .line 49
    .line 50
    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->value:I

    .line 51
    .line 52
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 53
    .line 54
    .line 55
    const-string v1, "contextId"

    .line 56
    .line 57
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->contextId:Ljava/lang/String;

    .line 58
    .line 59
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    return-object v0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/gecko/util/GeckoBundle;->y()Lorg/json/JSONObject;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method
