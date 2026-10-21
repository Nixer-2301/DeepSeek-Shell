.class Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoEditable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HideSoftInputTask"
.end annotation


# instance fields
.field private mCancelled:Z

.field private mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mCancelled:Z

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mCancelled:Z

    .line 3
    .line 4
    return-void
.end method

.method public run()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mCancelled:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 7
    .line 8
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    invoke-virtual {v1}, Landroid/view/View;->hasFocus()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-nez v1, :cond_1

    .line 23
    .line 24
    :goto_0
    return-void

    .line 25
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 30
    .line 31
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->hideSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 32
    .line 33
    .line 34
    return-void
.end method
