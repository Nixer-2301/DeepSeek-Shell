.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PromptResponse"
.end annotation


# instance fields
.field private final mPrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;->mPrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public dispatch(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;->mPrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->dispatch(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    const-string p0, "Trying to confirm/dismiss a null prompt."

    .line 10
    .line 11
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
