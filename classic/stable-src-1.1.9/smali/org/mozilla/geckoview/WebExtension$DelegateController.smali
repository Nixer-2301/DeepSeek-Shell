.class interface abstract Lorg/mozilla/geckoview/WebExtension$DelegateController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DelegateController"
.end annotation


# virtual methods
.method public abstract getActionDelegate()Lorg/mozilla/geckoview/WebExtension$ActionDelegate;
.end method

.method public abstract getBrowsingDataDelegate()Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;
.end method

.method public abstract getDownloadDelegate()Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;
.end method

.method public abstract getTabDelegate()Lorg/mozilla/geckoview/WebExtension$TabDelegate;
.end method

.method public abstract onActionDelegate(Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V
.end method

.method public abstract onBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;)V
.end method

.method public abstract onDownloadDelegate(Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;)V
.end method

.method public abstract onMessageDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;)V
.end method

.method public abstract onTabDelegate(Lorg/mozilla/geckoview/WebExtension$TabDelegate;)V
.end method
