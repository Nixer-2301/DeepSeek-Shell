.class public Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PermissionPromptResponse"
.end annotation


# instance fields
.field public final isPermissionsGranted:Ljava/lang/Boolean;

.field public final isPrivateModeGranted:Ljava/lang/Boolean;

.field public final isTechnicalAndInteractionDataGranted:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPermissionsGranted:Ljava/lang/Boolean;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPrivateModeGranted:Ljava/lang/Boolean;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isTechnicalAndInteractionDataGranted:Ljava/lang/Boolean;

    .line 9
    .line 10
    return-void
.end method
