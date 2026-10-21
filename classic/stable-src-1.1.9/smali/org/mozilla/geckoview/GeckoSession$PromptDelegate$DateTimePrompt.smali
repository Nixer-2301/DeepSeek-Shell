.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DateTimePrompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt$Type;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt$DatetimeType;
    }
.end annotation


# instance fields
.field public final defaultValue:Ljava/lang/String;

.field public final maxValue:Ljava/lang/String;

.field public final minValue:Ljava/lang/String;

.field public final stepValue:Ljava/lang/String;

.field public final type:I


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    const-string v1, ""

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-direct {p0, v1, v2, v2, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;I)V

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->type:I

    .line 10
    .line 11
    iput-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->defaultValue:Ljava/lang/String;

    .line 12
    .line 13
    iput-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->minValue:Ljava/lang/String;

    .line 14
    .line 15
    iput-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->maxValue:Ljava/lang/String;

    .line 16
    .line 17
    iput-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->stepValue:Ljava/lang/String;

    .line 18
    .line 19
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1

    const/4 v0, 0x0

    .line 20
    invoke-direct {p0, p1, p2, p8, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;I)V

    .line 21
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->type:I

    .line 22
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->defaultValue:Ljava/lang/String;

    .line 23
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->minValue:Ljava/lang/String;

    .line 24
    iput-object p6, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->maxValue:Ljava/lang/String;

    .line 25
    iput-object p7, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$DateTimePrompt;->stepValue:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public confirm(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "datetime"

    .line 6
    .line 7
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method
