.class final Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/PromptController$PromptHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PromptController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WebAuthnRelatedOriginHandler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public bridge synthetic callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;->callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 8
    invoke-interface {p3, p2, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;->onWebAuthnRelatedOriginPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
    .locals 0

    .line 35
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;->newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;

    move-result-object p0

    return-object p0
.end method

.method public newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;
    .locals 6

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;

    .line 2
    .line 3
    const-string p0, "id"

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {p1, p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const-string v2, "origin"

    .line 11
    .line 12
    invoke-virtual {p1, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    const-string v3, "rpId"

    .line 17
    .line 18
    invoke-virtual {p1, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    const-string v1, "isCreate"

    .line 23
    .line 24
    const/4 v4, 0x0

    .line 25
    invoke-virtual {p1, v1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    move-object v1, p0

    .line 30
    move-object v5, p2

    .line 31
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V

    .line 32
    .line 33
    .line 34
    return-object v0
.end method
