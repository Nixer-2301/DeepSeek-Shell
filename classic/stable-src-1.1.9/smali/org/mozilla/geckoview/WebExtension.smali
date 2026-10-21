.class public Lorg/mozilla/geckoview/WebExtension;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$MetaData;,
        Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException;,
        Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;,
        Lorg/mozilla/geckoview/WebExtension$DelegateController;,
        Lorg/mozilla/geckoview/WebExtension$MessageDelegate;,
        Lorg/mozilla/geckoview/WebExtension$TabDelegate;,
        Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;,
        Lorg/mozilla/geckoview/WebExtension$ActionDelegate;,
        Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;,
        Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;,
        Lorg/mozilla/geckoview/WebExtension$DownloadInitData;,
        Lorg/mozilla/geckoview/WebExtension$DownloadRequest;,
        Lorg/mozilla/geckoview/WebExtension$Download;,
        Lorg/mozilla/geckoview/WebExtension$MenuItem;,
        Lorg/mozilla/geckoview/WebExtension$Menu;,
        Lorg/mozilla/geckoview/WebExtension$Context;,
        Lorg/mozilla/geckoview/WebExtension$ContextFlags;,
        Lorg/mozilla/geckoview/WebExtension$EnabledFlags;,
        Lorg/mozilla/geckoview/WebExtension$DisabledFlags;,
        Lorg/mozilla/geckoview/WebExtension$BlocklistState;,
        Lorg/mozilla/geckoview/WebExtension$BlocklistStateFlags;,
        Lorg/mozilla/geckoview/WebExtension$SignedState;,
        Lorg/mozilla/geckoview/WebExtension$SignedStateFlags;,
        Lorg/mozilla/geckoview/WebExtension$InstallException;,
        Lorg/mozilla/geckoview/WebExtension$Action;,
        Lorg/mozilla/geckoview/WebExtension$MessageSender;,
        Lorg/mozilla/geckoview/WebExtension$Listener;,
        Lorg/mozilla/geckoview/WebExtension$SessionController;,
        Lorg/mozilla/geckoview/WebExtension$Sender;,
        Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;,
        Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;,
        Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;,
        Lorg/mozilla/geckoview/WebExtension$Port;,
        Lorg/mozilla/geckoview/WebExtension$PortDelegate;,
        Lorg/mozilla/geckoview/WebExtension$BrowsingDataTypes;,
        Lorg/mozilla/geckoview/WebExtension$WebExtensionFlags;,
        Lorg/mozilla/geckoview/WebExtension$Flags;
    }
.end annotation


# static fields
.field public static final DATA_COLLECTION_PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "WebExtension"


# instance fields
.field public final flags:J

.field public final id:Ljava/lang/String;

.field public final isBuiltIn:Z

.field public final location:Ljava/lang/String;

.field private final mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

.field public final metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 1
    const-string v11, "websiteActivity"

    .line 2
    .line 3
    const-string v12, "websiteContent"

    .line 4
    .line 5
    const-string v0, "authenticationInfo"

    .line 6
    .line 7
    const-string v1, "bookmarksInfo"

    .line 8
    .line 9
    const-string v2, "browsingActivity"

    .line 10
    .line 11
    const-string v3, "financialAndPaymentInfo"

    .line 12
    .line 13
    const-string v4, "healthInfo"

    .line 14
    .line 15
    const-string v5, "locationInfo"

    .line 16
    .line 17
    const-string v6, "none"

    .line 18
    .line 19
    const-string v7, "personalCommunications"

    .line 20
    .line 21
    const-string v8, "personallyIdentifyingInfo"

    .line 22
    .line 23
    const-string v9, "searchTerms"

    .line 24
    .line 25
    const-string v10, "technicalAndInteraction"

    .line 26
    .line 27
    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    new-instance v1, Ljava/util/ArrayList;

    .line 32
    .line 33
    const/16 v2, 0xd

    .line 34
    .line 35
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 36
    .line 37
    .line 38
    const/4 v3, 0x0

    .line 39
    :goto_0
    if-ge v3, v2, :cond_0

    .line 40
    .line 41
    aget-object v4, v0, v3

    .line 42
    .line 43
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    add-int/lit8 v3, v3, 0x1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    sput-object v0, Lorg/mozilla/geckoview/WebExtension;->DATA_COLLECTION_PERMISSIONS:Ljava/util/List;

    .line 57
    .line 58
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "locationURI"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p2, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->location:Ljava/lang/String;

    .line 12
    .line 13
    const-string v0, "webExtensionId"

    .line 14
    .line 15
    invoke-virtual {p2, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 20
    .line 21
    const/4 v0, 0x0

    .line 22
    const-string v2, "webExtensionFlags"

    .line 23
    .line 24
    invoke-virtual {p2, v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    int-to-long v2, v2

    .line 29
    iput-wide v2, p0, Lorg/mozilla/geckoview/WebExtension;->flags:J

    .line 30
    .line 31
    const-string v2, "isBuiltIn"

    .line 32
    .line 33
    invoke-virtual {p2, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension;->isBuiltIn:Z

    .line 38
    .line 39
    const-string v0, "metaData"

    .line 40
    .line 41
    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    if-eqz v2, :cond_0

    .line 46
    .line 47
    :try_start_0
    new-instance v1, Lorg/mozilla/geckoview/WebExtension$MetaData;

    .line 48
    .line 49
    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 50
    .line 51
    .line 52
    move-result-object p2

    .line 53
    invoke-direct {v1, p0, p2}, Lorg/mozilla/geckoview/WebExtension$MetaData;-><init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 54
    .line 55
    .line 56
    iput-object v1, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :catch_0
    move-exception p1

    .line 60
    new-instance p2, Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException;

    .line 61
    .line 62
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 63
    .line 64
    invoke-direct {p2, p1, p0}, Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException;-><init>(Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    throw p2

    .line 68
    :cond_0
    iput-object v1, p0, Lorg/mozilla/geckoview/WebExtension;->metaData:Lorg/mozilla/geckoview/WebExtension$MetaData;

    .line 69
    .line 70
    :goto_0
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;->controllerFor(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 75
    .line 76
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DelegateController;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 2
    .line 3
    return-object p0
.end method

.method public static fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 2

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    .line 6
    .line 7
    const-string v1, "extension"

    .line 8
    .line 9
    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 14
    .line 15
    .line 16
    return-object v0
.end method


# virtual methods
.method public getBrowsingDataDelegate()Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 2
    .line 3
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->getBrowsingDataDelegate()Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getDownloadDelegate()Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 2
    .line 3
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->getDownloadDelegate()Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public getTabDelegate()Lorg/mozilla/geckoview/WebExtension$TabDelegate;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 2
    .line 3
    invoke-interface {p0}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->getTabDelegate()Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public setActionDelegate(Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onActionDelegate(Lorg/mozilla/geckoview/WebExtension$ActionDelegate;)V

    .line 4
    .line 5
    .line 6
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const-string v1, "extensionId"

    .line 13
    .line 14
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 15
    .line 16
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    if-eqz p1, :cond_0

    .line 20
    .line 21
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const-string p1, "GeckoView:ActionDelegate:Attached"

    .line 26
    .line 27
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 28
    .line 29
    .line 30
    :cond_0
    return-void
.end method

.method public setBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setDownloadDelegate(Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onDownloadDelegate(Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setMessageDelegate(Lorg/mozilla/geckoview/WebExtension$MessageDelegate;Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 2
    .line 3
    invoke-interface {p0, p2, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onMessageDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageDelegate;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setTabDelegate(Lorg/mozilla/geckoview/WebExtension$TabDelegate;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->mDelegateController:Lorg/mozilla/geckoview/WebExtension$DelegateController;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/WebExtension$DelegateController;->onTabDelegate(Lorg/mozilla/geckoview/WebExtension$TabDelegate;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "WebExtension {location="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension;->location:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", id="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", flags="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-wide v1, p0, Lorg/mozilla/geckoview/WebExtension;->flags:J

    .line 29
    .line 30
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string p0, "}"

    .line 34
    .line 35
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0
.end method
