.class public interface abstract Lorg/mozilla/geckoview/WebExtension$TabDelegate;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "TabDelegate"
.end annotation


# virtual methods
.method public onNewTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public onOpenOptionsPage(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    .line 1
    return-void
.end method
