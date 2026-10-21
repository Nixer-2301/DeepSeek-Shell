.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ChoicePrompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Type;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$ChoiceType;
    }
.end annotation


# instance fields
.field public final choices:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

.field public final message:Ljava/lang/String;

.field public final type:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, p2, p6, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;I)V

    .line 3
    .line 4
    .line 5
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->message:Ljava/lang/String;

    .line 6
    .line 7
    iput p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->type:I

    .line 8
    .line 9
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->choices:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public confirm(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 0

    .line 55
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->confirm([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    return-object p0
.end method

.method public confirm(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 54
    :cond_0
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->id:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->confirm(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    return-object p0
.end method

.method public confirm([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 3

    .line 50
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->type:I

    const/4 v1, 0x1

    if-eq v1, v0, :cond_0

    const/4 v2, 0x2

    if-ne v2, v0, :cond_1

    :cond_0
    if-eqz p1, :cond_2

    array-length v0, p1

    if-ne v0, v1, :cond_2

    .line 51
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v1, "choices"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->w(Ljava/lang/String;[Ljava/lang/String;)V

    .line 52
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    return-object p0

    .line 53
    :cond_2
    invoke-static {}, Lyf0;->d()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public confirm([Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 5

    .line 1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->type:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-eq v2, v0, :cond_0

    .line 6
    .line 7
    const/4 v3, 0x2

    .line 8
    if-ne v3, v0, :cond_1

    .line 9
    .line 10
    :cond_0
    if-eqz p1, :cond_5

    .line 11
    .line 12
    array-length v0, p1

    .line 13
    if-ne v0, v2, :cond_5

    .line 14
    .line 15
    :cond_1
    if-nez p1, :cond_2

    .line 16
    .line 17
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->confirm([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0

    .line 22
    :cond_2
    array-length v0, p1

    .line 23
    new-array v2, v0, [Ljava/lang/String;

    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    :goto_0
    if-ge v3, v0, :cond_4

    .line 27
    .line 28
    aget-object v4, p1, v3

    .line 29
    .line 30
    if-nez v4, :cond_3

    .line 31
    .line 32
    move-object v4, v1

    .line 33
    goto :goto_1

    .line 34
    :cond_3
    iget-object v4, v4, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt$Choice;->id:Ljava/lang/String;

    .line 35
    .line 36
    :goto_1
    aput-object v4, v2, v3

    .line 37
    .line 38
    add-int/lit8 v3, v3, 0x1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_4
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$ChoicePrompt;->confirm([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0

    .line 46
    :cond_5
    invoke-static {}, Lyf0;->d()V

    .line 47
    .line 48
    .line 49
    return-object v1
.end method
