.class final Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;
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
    name = "CreditCardSaveHandler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest<",
        "Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;",
        ">;>;"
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
    invoke-direct {p0}, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest<",
            "Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;",
            ">;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 8
    invoke-interface {p3, p2, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;->onCreditCardSave(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 1
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;->callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;",
            ")",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest<",
            "Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 p0, 0x0

    .line 2
    const-string v0, "hint"

    .line 3
    .line 4
    invoke-virtual {p1, p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const-string v1, "creditCards"

    .line 9
    .line 10
    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    const/4 v2, 0x0

    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    return-object v2

    .line 18
    :cond_0
    array-length v3, v1

    .line 19
    new-array v4, v3, [Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;

    .line 20
    .line 21
    :goto_0
    if-ge p0, v3, :cond_1

    .line 22
    .line 23
    new-instance v5, Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;

    .line 24
    .line 25
    new-instance v6, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    .line 26
    .line 27
    aget-object v7, v1, p0

    .line 28
    .line 29
    invoke-direct {v6, v7}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 30
    .line 31
    .line 32
    invoke-direct {v5, v6, v0}, Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;-><init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;I)V

    .line 33
    .line 34
    .line 35
    aput-object v5, v4, p0

    .line 36
    .line 37
    add-int/lit8 p0, p0, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    new-instance p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;

    .line 41
    .line 42
    const-string v0, "id"

    .line 43
    .line 44
    invoke-virtual {p1, v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    invoke-direct {p0, p1, v4, p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;-><init>(Ljava/lang/String;[Lorg/mozilla/geckoview/Autocomplete$Option;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V

    .line 49
    .line 50
    .line 51
    return-object p0
.end method

.method public bridge synthetic newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;->newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;

    move-result-object p0

    return-object p0
.end method
