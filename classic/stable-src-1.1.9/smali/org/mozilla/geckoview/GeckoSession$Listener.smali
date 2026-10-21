.class Lorg/mozilla/geckoview/GeckoSession$Listener;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lzd;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Listener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "handleMessage "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    const-string v1, "GeckoSession"

    .line 16
    .line 17
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    const-string v0, "GeckoView:PinOnScreen"

    .line 21
    .line 22
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 29
    .line 30
    const-string p1, "pinned"

    .line 31
    .line 32
    const/4 p3, 0x0

    .line 33
    invoke-virtual {p2, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setShouldPinOnScreen(Z)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_0
    const-string v0, "GeckoView:Prompt"

    .line 42
    .line 43
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    const-string v1, "prompt"

    .line 48
    .line 49
    if-eqz v0, :cond_1

    .line 50
    .line 51
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 52
    .line 53
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->q(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 58
    .line 59
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    invoke-virtual {p1, p0, p2, p3}, Lorg/mozilla/geckoview/PromptController;->handleEvent(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :cond_1
    const-string p3, "GeckoView:Prompt:Dismiss"

    .line 68
    .line 69
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result p3

    .line 73
    if-eqz p3, :cond_2

    .line 74
    .line 75
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 76
    .line 77
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->q(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    const-string p1, "id"

    .line 82
    .line 83
    const/4 p3, 0x0

    .line 84
    invoke-virtual {p2, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PromptController;->dismissPrompt(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :cond_2
    const-string p3, "GeckoView:Prompt:Update"

    .line 93
    .line 94
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result p1

    .line 98
    if-eqz p1, :cond_3

    .line 99
    .line 100
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 101
    .line 102
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->q(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PromptController;->updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 111
    .line 112
    .line 113
    :cond_3
    return-void
.end method

.method public registerListeners()V
    .locals 6

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Listener;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "GeckoView:Prompt:Update"

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    const-string v3, "GeckoView:PinOnScreen"

    .line 11
    .line 12
    const-string v4, "GeckoView:Prompt"

    .line 13
    .line 14
    const-string v5, "GeckoView:Prompt:Dismiss"

    .line 15
    .line 16
    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lzd;[Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method
