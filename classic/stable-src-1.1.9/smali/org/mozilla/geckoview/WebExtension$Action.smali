.class public Lorg/mozilla/geckoview/WebExtension$Action;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Action"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$Action$ActionType;
    }
.end annotation


# static fields
.field static final TYPE_BROWSER_ACTION:I = 0x1

.field static final TYPE_PAGE_ACTION:I = 0x2


# instance fields
.field public final badgeBackgroundColor:Ljava/lang/Integer;

.field public final badgeText:Ljava/lang/String;

.field public final badgeTextColor:Ljava/lang/Integer;

.field public final enabled:Ljava/lang/Boolean;

.field public final icon:Lorg/mozilla/geckoview/Image;

.field private final mExtension:Lorg/mozilla/geckoview/WebExtension;

.field public final title:Ljava/lang/String;

.field final type:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 107
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->type:I

    const/4 v0, 0x0

    .line 108
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 109
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->title:Ljava/lang/String;

    .line 110
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->icon:Lorg/mozilla/geckoview/Image;

    .line 111
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->enabled:Ljava/lang/Boolean;

    .line 112
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeText:Ljava/lang/String;

    .line 113
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeTextColor:Ljava/lang/Integer;

    .line 114
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeBackgroundColor:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(ILorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$Action;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 5
    .line 6
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->type:I

    .line 7
    .line 8
    const-string p1, "title"

    .line 9
    .line 10
    const/4 p3, 0x0

    .line 11
    invoke-virtual {p2, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->title:Ljava/lang/String;

    .line 16
    .line 17
    const-string p1, "badgeText"

    .line 18
    .line 19
    invoke-virtual {p2, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeText:Ljava/lang/String;

    .line 24
    .line 25
    const-string p1, "badgeBackgroundColor"

    .line 26
    .line 27
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->i(Ljava/lang/String;)[D

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Action;->colorFromRgbaArray([D)Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeBackgroundColor:Ljava/lang/Integer;

    .line 36
    .line 37
    const-string p1, "badgeTextColor"

    .line 38
    .line 39
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->i(Ljava/lang/String;)[D

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Action;->colorFromRgbaArray([D)Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeTextColor:Ljava/lang/Integer;

    .line 48
    .line 49
    const-string p1, "icon"

    .line 50
    .line 51
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-eqz v0, :cond_0

    .line 56
    .line 57
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    invoke-static {p1}, Lorg/mozilla/geckoview/Image;->fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->icon:Lorg/mozilla/geckoview/Image;

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_0
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$Action;->icon:Lorg/mozilla/geckoview/Image;

    .line 69
    .line 70
    :goto_0
    const-string p1, "patternMatching"

    .line 71
    .line 72
    const/4 v0, 0x0

    .line 73
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 74
    .line 75
    .line 76
    move-result p1

    .line 77
    if-eqz p1, :cond_1

    .line 78
    .line 79
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 80
    .line 81
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->enabled:Ljava/lang/Boolean;

    .line 82
    .line 83
    return-void

    .line 84
    :cond_1
    const-string p1, "enabled"

    .line 85
    .line 86
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    if-eqz v1, :cond_2

    .line 91
    .line 92
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 93
    .line 94
    .line 95
    move-result p1

    .line 96
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->enabled:Ljava/lang/Boolean;

    .line 101
    .line 102
    return-void

    .line 103
    :cond_2
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$Action;->enabled:Ljava/lang/Boolean;

    .line 104
    .line 105
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/WebExtension$Action;Lorg/mozilla/geckoview/WebExtension$Action;)V
    .locals 2

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iget v0, p1, Lorg/mozilla/geckoview/WebExtension$Action;->type:I

    iget v1, p2, Lorg/mozilla/geckoview/WebExtension$Action;->type:I

    if-ne v0, v1, :cond_6

    .line 117
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->type:I

    .line 118
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension$Action;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 119
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension$Action;->title:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtension$Action;->title:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->title:Ljava/lang/String;

    .line 120
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension$Action;->icon:Lorg/mozilla/geckoview/Image;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtension$Action;->icon:Lorg/mozilla/geckoview/Image;

    :goto_1
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->icon:Lorg/mozilla/geckoview/Image;

    .line 121
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension$Action;->enabled:Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtension$Action;->enabled:Ljava/lang/Boolean;

    :goto_2
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->enabled:Ljava/lang/Boolean;

    .line 122
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension$Action;->badgeText:Ljava/lang/String;

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtension$Action;->badgeText:Ljava/lang/String;

    :goto_3
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeText:Ljava/lang/String;

    .line 123
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtension$Action;->badgeTextColor:Ljava/lang/Integer;

    if-eqz v0, :cond_4

    goto :goto_4

    :cond_4
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtension$Action;->badgeTextColor:Ljava/lang/Integer;

    :goto_4
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeTextColor:Ljava/lang/Integer;

    .line 124
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension$Action;->badgeBackgroundColor:Ljava/lang/Integer;

    if-eqz p1, :cond_5

    goto :goto_5

    .line 125
    :cond_5
    iget-object p1, p2, Lorg/mozilla/geckoview/WebExtension$Action;->badgeBackgroundColor:Ljava/lang/Integer;

    :goto_5
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeBackgroundColor:Ljava/lang/Integer;

    return-void

    .line 126
    :cond_6
    const-string p0, "defaultValue must be of the same type."

    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static synthetic a(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Action;->lambda$openPopup$1(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/WebExtension$Action;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Action;->lambda$click$0(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private colorFromRgbaArray([D)Ljava/lang/Integer;
    .locals 4

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_0
    const/4 p0, 0x3

    .line 6
    aget-wide v0, p1, p0

    .line 7
    .line 8
    double-to-int p0, v0

    .line 9
    const/4 v0, 0x0

    .line 10
    aget-wide v0, p1, v0

    .line 11
    .line 12
    double-to-int v0, v0

    .line 13
    const/4 v1, 0x1

    .line 14
    aget-wide v1, p1, v1

    .line 15
    .line 16
    double-to-int v1, v1

    .line 17
    const/4 v2, 0x2

    .line 18
    aget-wide v2, p1, v2

    .line 19
    .line 20
    double-to-int p1, v2

    .line 21
    invoke-static {p0, v0, v1, p1}, Landroid/graphics/Color;->argb(IIII)I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0
.end method

.method private synthetic lambda$click$0(Ljava/lang/String;)V
    .locals 2

    .line 1
    if-eqz p1, :cond_2

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 11
    .line 12
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtension;->a(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->getActionDelegate()Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    if-nez v0, :cond_1

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_1
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 24
    .line 25
    invoke-interface {v0, v1, p0}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onTogglePopup(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$Action;)Lorg/mozilla/geckoview/GeckoResult;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/geckoview/WebExtension$Action;->openPopup(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    :cond_2
    :goto_0
    return-void
.end method

.method private static synthetic lambda$openPopup$1(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    return-void

    .line 4
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    const/4 v1, 0x1

    .line 9
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setIsExtensionPopup(Z)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public click()V
    .locals 4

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
    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtension$Action;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    iget-object v2, v2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 10
    .line 11
    const-string v3, "extensionId"

    .line 12
    .line 13
    invoke-virtual {v0, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    iget v2, p0, Lorg/mozilla/geckoview/WebExtension$Action;->type:I

    .line 17
    .line 18
    if-ne v2, v1, :cond_0

    .line 19
    .line 20
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const-string v2, "GeckoView:BrowserAction:Click"

    .line 25
    .line 26
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    const/4 v1, 0x2

    .line 32
    if-ne v2, v1, :cond_1

    .line 33
    .line 34
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    const-string v2, "GeckoView:PageAction:Click"

    .line 39
    .line 40
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    :goto_0
    new-instance v1, Laa;

    .line 45
    .line 46
    const/16 v2, 0x1c

    .line 47
    .line 48
    invoke-direct {v1, p0, v2}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :cond_1
    const-string p0, "Unknown Action type"

    .line 56
    .line 57
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    return-void
.end method

.method public openPopup(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    return-void

    .line 4
    :cond_0
    new-instance p0, Laa;

    .line 5
    .line 6
    const/16 v0, 0x1b

    .line 7
    .line 8
    invoke-direct {p0, p2, v0}, Laa;-><init>(Ljava/lang/Object;I)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Action {\n\ttitle: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->title:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ",\n\ticon: "

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->icon:Lorg/mozilla/geckoview/Image;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ",\n\tenabled: "

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->enabled:Ljava/lang/Boolean;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, ",\n\tbadgeText: "

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeText:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v1, ",\n\tbadgeTextColor: "

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeTextColor:Ljava/lang/Integer;

    .line 49
    .line 50
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v1, ",\n\tbadgeBackgroundColor: "

    .line 54
    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Action;->badgeBackgroundColor:Ljava/lang/Integer;

    .line 59
    .line 60
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    const-string p0, ",\n}"

    .line 64
    .line 65
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    return-object p0
.end method

.method public withDefault(Lorg/mozilla/geckoview/WebExtension$Action;)Lorg/mozilla/geckoview/WebExtension$Action;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Action;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/WebExtension$Action;-><init>(Lorg/mozilla/geckoview/WebExtension$Action;Lorg/mozilla/geckoview/WebExtension$Action;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method
