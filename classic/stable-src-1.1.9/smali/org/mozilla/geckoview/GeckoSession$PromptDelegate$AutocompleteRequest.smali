.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AutocompleteRequest"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/mozilla/geckoview/Autocomplete$Option<",
        "*>;>",
        "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;"
    }
.end annotation


# instance fields
.field public final options:[Lorg/mozilla/geckoview/Autocomplete$Option;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;[Lorg/mozilla/geckoview/Autocomplete$Option;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[TT;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;",
            ")V"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    invoke-direct {p0, p1, v0, p3, v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;I)V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;->options:[Lorg/mozilla/geckoview/Autocomplete$Option;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public confirm(Lorg/mozilla/geckoview/Autocomplete$Option;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/Autocomplete$Option<",
            "*>;)",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "selection"

    .line 6
    .line 7
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autocomplete$Option;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->q(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 12
    .line 13
    .line 14
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0
.end method

.method public dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 0

    .line 1
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
