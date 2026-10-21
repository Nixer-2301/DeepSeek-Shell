.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProviderAccounts"
.end annotation


# instance fields
.field public final accounts:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

.field public final id:I

.field public final provider:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;


# direct methods
.method public constructor <init>(ILorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;->id:I

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;->provider:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;->accounts:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    .line 9
    .line 10
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    const-string v1, "accountIndex"

    .line 3
    .line 4
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    const-string v2, "provider"

    .line 9
    .line 10
    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    const-string v3, "accounts"

    .line 19
    .line 20
    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    if-nez p0, :cond_0

    .line 25
    .line 26
    new-instance p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;

    .line 27
    .line 28
    new-array v0, v0, [Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    .line 29
    .line 30
    invoke-direct {p0, v1, v2, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;-><init>(ILorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;)V

    .line 31
    .line 32
    .line 33
    return-object p0

    .line 34
    :cond_0
    array-length v3, p0

    .line 35
    new-array v3, v3, [Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    .line 36
    .line 37
    :goto_0
    array-length v4, p0

    .line 38
    if-ge v0, v4, :cond_1

    .line 39
    .line 40
    aget-object v4, p0, v0

    .line 41
    .line 42
    invoke-static {v4}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    aput-object v4, v3, v0

    .line 47
    .line 48
    add-int/lit8 v0, v0, 0x1

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_1
    new-instance p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;

    .line 52
    .line 53
    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;-><init>(ILorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;)V

    .line 54
    .line 55
    .line 56
    return-object p0
.end method
