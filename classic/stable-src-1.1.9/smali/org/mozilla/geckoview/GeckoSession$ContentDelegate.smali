.class public interface abstract Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ContentDelegate"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;
    }
.end annotation


# virtual methods
.method public onCloseRequest(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onContextMenu(Lorg/mozilla/geckoview/GeckoSession;IILorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onCrash(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onExternalResponse(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onFirstComposite(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onFirstContentfulPaint(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onFocusRequest(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onFullScreen(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public onHideDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onKill(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onMetaViewportFitChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onPaintStatusReset(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onPointerIconChange(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/PointerIcon;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0, p2}, Landroid/view/View;->setPointerIcon(Landroid/view/PointerIcon;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public onPreviewImage(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onShowDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onSlowScript(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/SlowScriptResponse;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public onTitleChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onWebAppManifest(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;)V
    .locals 0

    .line 1
    return-void
.end method
