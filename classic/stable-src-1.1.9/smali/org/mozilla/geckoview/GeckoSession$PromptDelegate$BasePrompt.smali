.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BasePrompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;
    }
.end annotation


# instance fields
.field id:Ljava/lang/String;

.field private mDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

.field private mIsCompleted:Z

.field private mIsConfirmed:Z

.field private final mObserver:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;",
            ">;"
        }
    .end annotation
.end field

.field private mResult:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final title:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->title:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsConfirmed:Z

    .line 10
    .line 11
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    .line 12
    .line 13
    new-instance p1, Ljava/lang/ref/WeakReference;

    .line 14
    .line 15
    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mObserver:Ljava/lang/ref/WeakReference;

    .line 19
    .line 20
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;I)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V

    return-void
.end method

.method private complete()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mObserver:Ljava/lang/ref/WeakReference;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;->onPromptCompleted(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method


# virtual methods
.method public confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsConfirmed:Z

    .line 7
    .line 8
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->complete()V

    .line 9
    .line 10
    .line 11
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 12
    .line 13
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;-><init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 14
    .line 15
    .line 16
    return-object v0

    .line 17
    :cond_0
    const-string p0, "Cannot confirm/dismiss a Prompt twice."

    .line 18
    .line 19
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    const/4 p0, 0x0

    .line 23
    return-object p0
.end method

.method public dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->complete()V

    .line 6
    .line 7
    .line 8
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 9
    .line 10
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;-><init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 11
    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_0
    const-string p0, "Cannot confirm/dismiss a Prompt twice."

    .line 15
    .line 16
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    return-object p0
.end method

.method public dispatch(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsConfirmed:Z

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mResult:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 15
    .line 16
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :cond_1
    const-string p0, "Trying to dispatch an incomplete prompt."

    .line 21
    .line 22
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mResult:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mResult:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mResult:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 14
    .line 15
    return-object p0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    .line 2
    .line 3
    return-object p0
.end method

.method public isComplete()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mIsCompleted:Z

    .line 2
    .line 3
    return p0
.end method

.method public setDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    .line 2
    .line 3
    return-void
.end method
