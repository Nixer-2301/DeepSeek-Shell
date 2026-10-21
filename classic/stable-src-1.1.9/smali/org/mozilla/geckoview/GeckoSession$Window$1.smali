.class Lorg/mozilla/geckoview/GeckoSession$Window$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoSession$Window;->onLoadRequest(Ljava/lang/String;IILjava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession$Window;

.field final synthetic val$addMarker:Ljava/lang/Runnable;

.field final synthetic val$flags:I

.field final synthetic val$hasUserGesture:Z

.field final synthetic val$isTopLevel:Z

.field final synthetic val$res:Lorg/mozilla/geckoview/GeckoResult;

.field final synthetic val$session:Lorg/mozilla/geckoview/GeckoSession;

.field final synthetic val$triggeringUri:Ljava/lang/String;

.field final synthetic val$uri:Ljava/lang/String;

.field final synthetic val$windowType:I


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;IIZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->this$0:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$session:Lorg/mozilla/geckoview/GeckoSession;

    .line 4
    .line 5
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    .line 6
    .line 7
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    .line 8
    .line 9
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$uri:Ljava/lang/String;

    .line 10
    .line 11
    iput-object p6, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$triggeringUri:Ljava/lang/String;

    .line 12
    .line 13
    iput p7, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$windowType:I

    .line 14
    .line 15
    iput p8, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$flags:I

    .line 16
    .line 17
    iput-boolean p9, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$hasUserGesture:Z

    .line 18
    .line 19
    iput-boolean p10, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$isTopLevel:Z

    .line 20
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Lorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$Window$1;->lambda$run$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Lorg/mozilla/geckoview/AllowOrDeny;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$Window$1;->lambda$run$1(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$run$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Lorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    .line 2
    .line 3
    if-ne p2, v0, :cond_0

    .line 4
    .line 5
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 6
    .line 7
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 12
    .line 13
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    :goto_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private static synthetic lambda$run$1(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 2
    .line 3
    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getNavigationDelegate()Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    .line 10
    .line 11
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    .line 17
    .line 18
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$uri:Ljava/lang/String;

    .line 23
    .line 24
    invoke-static {v1}, Ln1;->d(Ljava/lang/String;)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    const/4 v2, 0x0

    .line 29
    if-nez v1, :cond_1

    .line 30
    .line 31
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$session:Lorg/mozilla/geckoview/GeckoSession;

    .line 32
    .line 33
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$uri:Ljava/lang/String;

    .line 34
    .line 35
    new-instance v4, Lorg/mozilla/geckoview/WebRequestError;

    .line 36
    .line 37
    const/16 v5, 0x35

    .line 38
    .line 39
    const/4 v6, 0x5

    .line 40
    invoke-direct {v4, v5, v6, v2}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    .line 41
    .line 42
    .line 43
    invoke-interface {v0, v1, v3, v4}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    .line 44
    .line 45
    .line 46
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    .line 47
    .line 48
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 49
    .line 50
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    .line 54
    .line 55
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_1
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$triggeringUri:Ljava/lang/String;

    .line 60
    .line 61
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    if-eqz v1, :cond_2

    .line 66
    .line 67
    :goto_0
    move-object v5, v2

    .line 68
    goto :goto_1

    .line 69
    :cond_2
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$triggeringUri:Ljava/lang/String;

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :goto_1
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    .line 73
    .line 74
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$uri:Ljava/lang/String;

    .line 75
    .line 76
    iget v6, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$windowType:I

    .line 77
    .line 78
    iget v7, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$flags:I

    .line 79
    .line 80
    iget-boolean v8, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$hasUserGesture:Z

    .line 81
    .line 82
    const/4 v9, 0x0

    .line 83
    invoke-direct/range {v3 .. v9}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 84
    .line 85
    .line 86
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$isTopLevel:Z

    .line 87
    .line 88
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$session:Lorg/mozilla/geckoview/GeckoSession;

    .line 89
    .line 90
    if-eqz v1, :cond_3

    .line 91
    .line 92
    invoke-interface {v0, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    goto :goto_2

    .line 97
    :cond_3
    invoke-interface {v0, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onSubframeLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    :goto_2
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    .line 102
    .line 103
    if-nez v0, :cond_4

    .line 104
    .line 105
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 106
    .line 107
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 108
    .line 109
    .line 110
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    .line 111
    .line 112
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 113
    .line 114
    .line 115
    return-void

    .line 116
    :cond_4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    .line 117
    .line 118
    new-instance v2, Lorg/mozilla/geckoview/l;

    .line 119
    .line 120
    const/4 v3, 0x0

    .line 121
    invoke-direct {v2, v1, p0, v3}, Lorg/mozilla/geckoview/l;-><init>(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;I)V

    .line 122
    .line 123
    .line 124
    new-instance v3, Lorg/mozilla/geckoview/l;

    .line 125
    .line 126
    const/4 v4, 0x1

    .line 127
    invoke-direct {v3, v1, p0, v4}, Lorg/mozilla/geckoview/l;-><init>(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;I)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 131
    .line 132
    .line 133
    return-void
.end method
