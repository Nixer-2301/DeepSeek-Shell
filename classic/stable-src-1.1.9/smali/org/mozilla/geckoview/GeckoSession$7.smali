.class Lorg/mozilla/geckoview/GeckoSession$7;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/GeckoSession$7;ILorg/mozilla/geckoview/SlowScriptResponse;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$7;->lambda$handleMessage$0(ILorg/mozilla/geckoview/SlowScriptResponse;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$handleMessage$0(ILorg/mozilla/geckoview/SlowScriptResponse;)V
    .locals 2

    .line 1
    if-eqz p2, :cond_2

    .line 2
    .line 3
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 6
    .line 7
    .line 8
    const-string v1, "hangId"

    .line 9
    .line 10
    invoke-virtual {v0, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 11
    .line 12
    .line 13
    sget-object p1, Lorg/mozilla/geckoview/GeckoSession$15;->$SwitchMap$org$mozilla$geckoview$SlowScriptResponse:[I

    .line 14
    .line 15
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    .line 16
    .line 17
    .line 18
    move-result p2

    .line 19
    aget p1, p1, p2

    .line 20
    .line 21
    const/4 p2, 0x1

    .line 22
    if-eq p1, p2, :cond_1

    .line 23
    .line 24
    const/4 p2, 0x2

    .line 25
    if-eq p1, p2, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 29
    .line 30
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->m(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    const-string p1, "GeckoView:HangReportWait"

    .line 35
    .line 36
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 41
    .line 42
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->m(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    const-string p1, "GeckoView:HangReportStop"

    .line 47
    .line 48
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 49
    .line 50
    .line 51
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 90
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$7;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    new-instance p4, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v0, "handleMessage "

    .line 4
    .line 5
    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p2, " uri="

    .line 12
    .line 13
    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    const-string p2, "uri"

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    invoke-virtual {p3, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p2

    .line 30
    const-string p4, "GeckoSession"

    .line 31
    .line 32
    invoke-static {p4, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 36
    .line 37
    const-string p4, "scriptFileName"

    .line 38
    .line 39
    invoke-virtual {p3, p4, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p4

    .line 43
    invoke-interface {p1, p2, p4}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onSlowScript(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    const/4 p2, 0x0

    .line 48
    const-string p4, "hangId"

    .line 49
    .line 50
    if-eqz p1, :cond_0

    .line 51
    .line 52
    invoke-virtual {p3, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 53
    .line 54
    .line 55
    move-result p2

    .line 56
    new-instance p3, Lorg/mozilla/geckoview/b;

    .line 57
    .line 58
    const/4 p4, 0x1

    .line 59
    invoke-direct {p3, p2, p4, p0}, Lorg/mozilla/geckoview/b;-><init>(IILjava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p1, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :cond_0
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 67
    .line 68
    invoke-direct {p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 69
    .line 70
    .line 71
    invoke-virtual {p3, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 72
    .line 73
    .line 74
    move-result p2

    .line 75
    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 76
    .line 77
    .line 78
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$7;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 79
    .line 80
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->m(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    const-string p2, "GeckoView:HangReportStop"

    .line 85
    .line 86
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 87
    .line 88
    .line 89
    return-void
.end method
