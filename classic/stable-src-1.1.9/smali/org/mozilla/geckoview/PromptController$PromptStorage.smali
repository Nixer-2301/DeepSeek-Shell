.class Lorg/mozilla/geckoview/PromptController$PromptStorage;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PromptController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PromptStorage"
.end annotation


# instance fields
.field private final mPrompts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    .line 10
    .line 11
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lorg/mozilla/geckoview/PromptController$PromptStorage;-><init>()V

    return-void
.end method


# virtual methods
.method public addPrompt(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v1, "Prompt already exists! id="

    .line 12
    .line 13
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-string v1, "Prompts"

    .line 24
    .line 25
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    .line 29
    .line 30
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public dismiss(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;->onPromptDismiss(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 19
    .line 20
    .line 21
    :cond_1
    iget-object p0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    .line 22
    .line 23
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    .line 24
    .line 25
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public onPromptCompleted(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    .line 2
    .line 3
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public update(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    .line 2
    .line 3
    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    .line 4
    .line 5
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    :goto_0
    return-void

    .line 21
    :cond_1
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->setDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;)V

    .line 22
    .line 23
    .line 24
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptInstanceDelegate;->onPromptUpdate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lorg/mozilla/geckoview/PromptController$PromptStorage;->mPrompts:Ljava/util/Map;

    .line 28
    .line 29
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    .line 30
    .line 31
    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    return-void
.end method
