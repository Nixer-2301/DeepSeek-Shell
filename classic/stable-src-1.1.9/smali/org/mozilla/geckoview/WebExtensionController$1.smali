.class Lorg/mozilla/geckoview/WebExtensionController$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/WebExtensionController;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$1;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public controllerFor(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DelegateController;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;

    .line 2
    .line 3
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController$1;->this$0:Lorg/mozilla/geckoview/WebExtensionController;

    .line 4
    .line 5
    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$DelegateController;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method
