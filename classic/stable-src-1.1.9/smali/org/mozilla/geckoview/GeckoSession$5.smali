.class Lorg/mozilla/geckoview/GeckoSession$5;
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
        "Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/io/InputStream;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$5;->lambda$handleMessage$2(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/io/InputStream;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$5;->lambda$handleMessage$3(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$5;->lambda$handleMessage$1(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$5;->lambda$handleMessage$0(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Boolean;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Boolean;)V
    .locals 1

    .line 1
    const-string p2, "isPdfSuccessful"

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 8
    .line 9
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->m(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    const-string p2, "GeckoView:DotPrintFinish"

    .line 14
    .line 15
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    const-string v0, "isPdfSuccessful"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 5
    .line 6
    .line 7
    instance-of v0, p2, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    check-cast p2, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    .line 12
    .line 13
    iget p2, p2, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    .line 14
    .line 15
    const-string v0, "errorReason"

    .line 16
    .line 17
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 21
    .line 22
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->m(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const-string p2, "GeckoView:DotPrintFinish"

    .line 27
    .line 28
    invoke-virtual {p0, p2, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 29
    .line 30
    .line 31
    const/4 p0, 0x0

    .line 32
    return-object p0
.end method

.method private synthetic lambda$handleMessage$2(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/io/InputStream;)V
    .locals 1

    .line 1
    invoke-interface {p1, p3}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    :try_start_0
    new-instance p3, Lorg/mozilla/geckoview/i;

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    invoke-direct {p3, p0, p2, v0}, Lorg/mozilla/geckoview/i;-><init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;I)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    new-instance p3, Lorg/mozilla/geckoview/i;

    .line 16
    .line 17
    const/4 v0, 0x2

    .line 18
    invoke-direct {p3, p0, p2, v0}, Lorg/mozilla/geckoview/i;-><init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1, p3}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :catch_0
    move-exception p1

    .line 26
    const-string p3, "isPdfSuccessful"

    .line 27
    .line 28
    const/4 v0, 0x0

    .line 29
    invoke-virtual {p2, p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 30
    .line 31
    .line 32
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 33
    .line 34
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->m(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    const-string p3, "GeckoView:DotPrintFinish"

    .line 39
    .line 40
    invoke-virtual {p0, p3, p2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 41
    .line 42
    .line 43
    const-string p0, "GeckoSession"

    .line 44
    .line 45
    const-string p2, "Print delegate needs to be fully implemented to print."

    .line 46
    .line 47
    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    return-void
.end method

.method private synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 1
    const-string v0, "isPdfSuccessful"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 5
    .line 6
    .line 7
    instance-of v0, p2, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    move-object v0, p2

    .line 12
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    .line 13
    .line 14
    iget v0, v0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    .line 15
    .line 16
    const-string v1, "errorReason"

    .line 17
    .line 18
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->s(ILjava/lang/String;)V

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 22
    .line 23
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->m(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    const-string v0, "GeckoView:DotPrintFinish"

    .line 28
    .line 29
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 30
    .line 31
    .line 32
    const-string p0, "GeckoSession"

    .line 33
    .line 34
    const-string p1, "Could not complete DotPrintRequest."

    .line 35
    .line 36
    invoke-static {p0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 37
    .line 38
    .line 39
    const/4 p0, 0x0

    .line 40
    return-object p0
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 51
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$5;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1
    const-string p4, "GeckoView:DotPrintRequest"

    .line 2
    .line 3
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    if-eqz p2, :cond_0

    .line 8
    .line 9
    const-string p2, "canonicalBrowsingContextId"

    .line 10
    .line 11
    const-wide/16 v0, 0x0

    .line 12
    .line 13
    invoke-virtual {p3, v0, v1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 14
    .line 15
    .line 16
    move-result-wide p2

    .line 17
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$5;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 22
    .line 23
    invoke-static {p3, p2}, Lorg/mozilla/geckoview/GeckoSession;->s(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    new-instance p3, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 28
    .line 29
    invoke-direct {p3}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 30
    .line 31
    .line 32
    new-instance p4, Lorg/mozilla/geckoview/h;

    .line 33
    .line 34
    invoke-direct {p4, p0, p1, p3}, Lorg/mozilla/geckoview/h;-><init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p2, p4}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    new-instance p2, Lorg/mozilla/geckoview/i;

    .line 42
    .line 43
    const/4 p4, 0x0

    .line 44
    invoke-direct {p2, p0, p3, p4}, Lorg/mozilla/geckoview/i;-><init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;I)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 48
    .line 49
    .line 50
    :cond_0
    return-void
.end method
