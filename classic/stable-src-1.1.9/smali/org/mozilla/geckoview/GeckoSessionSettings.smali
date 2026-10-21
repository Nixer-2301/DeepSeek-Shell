.class public final Lorg/mozilla/geckoview/GeckoSessionSettings;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSessionSettings$Key;,
        Lorg/mozilla/geckoview/GeckoSessionSettings$ViewportMode;,
        Lorg/mozilla/geckoview/GeckoSessionSettings$UserAgentMode;,
        Lorg/mozilla/geckoview/GeckoSessionSettings$DisplayMode;,
        Lorg/mozilla/geckoview/GeckoSessionSettings$Builder;
    }
.end annotation


# static fields
.field private static final ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoSessionSettings;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEBUG:Z = false

.field private static final DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final DISPLAY_MODE_BROWSER:I = 0x0

.field public static final DISPLAY_MODE_FULLSCREEN:I = 0x3

.field public static final DISPLAY_MODE_MINIMAL_UI:I = 0x1

.field public static final DISPLAY_MODE_STANDALONE:I = 0x2

.field private static final FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoSessionSettings"

.field private static final SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final USER_AGENT_MODE_DESKTOP:I = 0x1

.field public static final USER_AGENT_MODE_MOBILE:I = 0x0

.field public static final USER_AGENT_MODE_VR:I = 0x2

.field private static final USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final VIEWPORT_MODE_DESKTOP:I = 0x1

.field public static final VIEWPORT_MODE_MOBILE:I


# instance fields
.field private final mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    const-string v3, "chromeUri"

    .line 9
    .line 10
    const/4 v4, 0x0

    .line 11
    invoke-direct {v0, v3, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 12
    .line 13
    .line 14
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 15
    .line 16
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 17
    .line 18
    const-string v3, "screenId"

    .line 19
    .line 20
    invoke-direct {v0, v3, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 21
    .line 22
    .line 23
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 24
    .line 25
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 26
    .line 27
    const-string v3, "useTrackingProtection"

    .line 28
    .line 29
    invoke-direct {v0, v3}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 33
    .line 34
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 35
    .line 36
    const-string v3, "usePrivateMode"

    .line 37
    .line 38
    invoke-direct {v0, v3, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 39
    .line 40
    .line 41
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 42
    .line 43
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 44
    .line 45
    const/4 v3, 0x0

    .line 46
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object v5

    .line 50
    const/4 v6, 0x2

    .line 51
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v6

    .line 55
    filled-new-array {v5, v2, v6}, [Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object v7

    .line 59
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 60
    .line 61
    .line 62
    move-result-object v7

    .line 63
    const-string v8, "userAgentMode"

    .line 64
    .line 65
    invoke-direct {v0, v8, v3, v7}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 66
    .line 67
    .line 68
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 69
    .line 70
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 71
    .line 72
    const-string v7, "userAgentOverride"

    .line 73
    .line 74
    invoke-direct {v0, v7, v3, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 75
    .line 76
    .line 77
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 78
    .line 79
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 80
    .line 81
    filled-new-array {v5, v2}, [Ljava/lang/Integer;

    .line 82
    .line 83
    .line 84
    move-result-object v7

    .line 85
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 86
    .line 87
    .line 88
    move-result-object v7

    .line 89
    const-string v8, "viewportMode"

    .line 90
    .line 91
    invoke-direct {v0, v8, v3, v7}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 92
    .line 93
    .line 94
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 95
    .line 96
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 97
    .line 98
    const/4 v7, 0x3

    .line 99
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 100
    .line 101
    .line 102
    move-result-object v7

    .line 103
    filled-new-array {v5, v2, v6, v7}, [Ljava/lang/Integer;

    .line 104
    .line 105
    .line 106
    move-result-object v2

    .line 107
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 108
    .line 109
    .line 110
    move-result-object v2

    .line 111
    const-string v5, "displayMode"

    .line 112
    .line 113
    invoke-direct {v0, v5, v3, v2}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 114
    .line 115
    .line 116
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 117
    .line 118
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 119
    .line 120
    const-string v2, "suspendMediaWhenInactive"

    .line 121
    .line 122
    invoke-direct {v0, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 123
    .line 124
    .line 125
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 126
    .line 127
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 128
    .line 129
    const-string v2, "allowJavascript"

    .line 130
    .line 131
    invoke-direct {v0, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 132
    .line 133
    .line 134
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 135
    .line 136
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 137
    .line 138
    const-string v2, "fullAccessibilityTree"

    .line 139
    .line 140
    invoke-direct {v0, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 141
    .line 142
    .line 143
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 144
    .line 145
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 146
    .line 147
    const-string v2, "isExtensionPopup"

    .line 148
    .line 149
    invoke-direct {v0, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 150
    .line 151
    .line 152
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 153
    .line 154
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 155
    .line 156
    const-string v2, "sessionContextId"

    .line 157
    .line 158
    invoke-direct {v0, v2, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 159
    .line 160
    .line 161
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 162
    .line 163
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 164
    .line 165
    const-string v2, "unsafeSessionContextId"

    .line 166
    .line 167
    invoke-direct {v0, v2, v1, v4}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 168
    .line 169
    .line 170
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 171
    .line 172
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings$1;

    .line 173
    .line 174
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSessionSettings$1;-><init>()V

    .line 175
    .line 176
    .line 177
    sput-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 178
    .line 179
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 128
    invoke-direct {p0, v0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V
    .locals 1

    const/4 v0, 0x0

    .line 127
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    new-instance p2, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 9
    .line 10
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    invoke-direct {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 19
    .line 20
    invoke-direct {p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 24
    .line 25
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 26
    .line 27
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 28
    .line 29
    const/4 p2, 0x0

    .line 30
    invoke-virtual {p1, p0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 34
    .line 35
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 36
    .line 37
    const/4 v0, 0x0

    .line 38
    invoke-virtual {p1, v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 39
    .line 40
    .line 41
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 42
    .line 43
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 44
    .line 45
    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 46
    .line 47
    .line 48
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 49
    .line 50
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 51
    .line 52
    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 53
    .line 54
    .line 55
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 56
    .line 57
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 58
    .line 59
    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 60
    .line 61
    .line 62
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 63
    .line 64
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 65
    .line 66
    const/4 v1, 0x1

    .line 67
    invoke-virtual {p1, p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 68
    .line 69
    .line 70
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 71
    .line 72
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 73
    .line 74
    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 75
    .line 76
    .line 77
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 78
    .line 79
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 82
    .line 83
    .line 84
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 85
    .line 86
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 87
    .line 88
    invoke-virtual {p1, v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 89
    .line 90
    .line 91
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 92
    .line 93
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 94
    .line 95
    invoke-virtual {p1, p0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 99
    .line 100
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 101
    .line 102
    invoke-virtual {p1, v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 103
    .line 104
    .line 105
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 106
    .line 107
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 108
    .line 109
    invoke-virtual {p1, v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 110
    .line 111
    .line 112
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 113
    .line 114
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 115
    .line 116
    invoke-virtual {p1, p0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    sget-object p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 120
    .line 121
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 122
    .line 123
    invoke-virtual {p1, p0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/GeckoSessionSettings;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setChromeUri(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic b(Lorg/mozilla/geckoview/GeckoSessionSettings;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setContextId(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic c(Lorg/mozilla/geckoview/GeckoSessionSettings;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setScreenId(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic d(Lorg/mozilla/geckoview/GeckoSessionSettings;Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUsePrivateMode(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private dispatchUpdate()V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "GeckoView:UpdateSettings"

    .line 10
    .line 11
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method private getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-virtual {p0, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    monitor-exit v0

    .line 14
    return p0

    .line 15
    :catchall_0
    move-exception p0

    .line 16
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    throw p0
.end method

.method private getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-virtual {p0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    monitor-exit v0

    .line 14
    return p0

    .line 15
    :catchall_0
    move-exception p0

    .line 16
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    throw p0
.end method

.method private getString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-virtual {p0, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    monitor-exit v0

    .line 14
    return-object p0

    .line 15
    :catchall_0
    move-exception p0

    .line 16
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    throw p0
.end method

.method private setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->valueChangedLocked(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 15
    .line 16
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 19
    .line 20
    .line 21
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->dispatchUpdate()V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catchall_0
    move-exception p0

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    :goto_0
    monitor-exit v0

    .line 28
    return-void

    .line 29
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    throw p0
.end method

.method private setChromeUri(Ljava/lang/String;)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private setContextId(Ljava/lang/String;)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 7
    .line 8
    invoke-static {p1}, Lorg/mozilla/geckoview/StorageController;->createSafeSessionContextId(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method private setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->valueChangedLocked(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 15
    .line 16
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v1, p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->dispatchUpdate()V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catchall_0
    move-exception p0

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    :goto_0
    monitor-exit v0

    .line 28
    return-void

    .line 29
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    throw p0
.end method

.method private setScreenId(I)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->valueChangedLocked(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/Object;)Z

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->dispatchUpdate()V

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catchall_0
    move-exception p0

    .line 22
    goto :goto_1

    .line 23
    :cond_0
    :goto_0
    monitor-exit v0

    .line 24
    return-void

    .line 25
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    throw p0
.end method

.method private setUsePrivateMode(Z)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private valueChangedLocked(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoSessionSettings$Key<",
            "TT;>;TT;)Z"
        }
    .end annotation

    .line 1
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->initOnly:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const-string p0, "Read-only property"

    .line 12
    .line 13
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return v1

    .line 17
    :cond_1
    :goto_0
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->values:Ljava/util/Collection;

    .line 18
    .line 19
    if-eqz v0, :cond_3

    .line 20
    .line 21
    invoke-interface {v0, p2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_2

    .line 26
    .line 27
    goto :goto_1

    .line 28
    :cond_2
    const-string p0, "Invalid value"

    .line 29
    .line 30
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    return v1

    .line 34
    :cond_3
    :goto_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 35
    .line 36
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 37
    .line 38
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 39
    .line 40
    invoke-virtual {p0, p1}, Lvs0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    if-eq p0, p2, :cond_5

    .line 45
    .line 46
    if-eqz p0, :cond_4

    .line 47
    .line 48
    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result p0

    .line 52
    if-nez p0, :cond_5

    .line 53
    .line 54
    :cond_4
    const/4 p0, 0x1

    .line 55
    return p0

    .line 56
    :cond_5
    return v1
.end method


# virtual methods
.method public describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    check-cast p1, Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 8
    .line 9
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    const/4 p0, 0x1

    .line 18
    return p0

    .line 19
    :cond_0
    const/4 p0, 0x0

    .line 20
    return p0
.end method

.method public getAllowJavascript()Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getChromeUri()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->CHROME_URI:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getContextId()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->UNSAFE_CONTEXT_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getDisplayMode()I
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getFullAccessibilityTree()Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getIsExtensionPopup()Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getScreenId()I
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SCREEN_ID:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getSuspendMediaWhenInactive()Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getUsePrivateMode()Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_PRIVATE_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getUseTrackingProtection()Z
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getUserAgentMode()I
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getUserAgentOverride()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getViewportMode()I
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 4
    .line 5
    invoke-virtual {p0}, Lvs0;->hashCode()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->x(Landroid/os/Parcel;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setAllowJavascript(Z)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->ALLOW_JAVASCRIPT:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setDisplayMode(I)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->DISPLAY_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setFullAccessibilityTree(Z)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->FULL_ACCESSIBILITY_TREE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setIsExtensionPopup(Z)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->IS_EXTENSION_POPUP:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setSuspendMediaWhenInactive(Z)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->SUSPEND_MEDIA_WHEN_INACTIVE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setUseTrackingProtection(Z)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USE_TRACKING_PROTECTION:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setBoolean(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setUserAgentMode(I)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setUserAgentOverride(Ljava/lang/String;)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->USER_AGENT_OVERRIDE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setString(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setViewportMode(I)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/GeckoSessionSettings;->VIEWPORT_MODE:Lorg/mozilla/geckoview/GeckoSessionSettings$Key;

    .line 2
    .line 3
    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setInt(Lorg/mozilla/geckoview/GeckoSessionSettings$Key;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/gecko/util/GeckoBundle;->c:Lvs0;

    .line 4
    .line 5
    invoke-virtual {p0}, Lvs0;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSessionSettings;->mBundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
