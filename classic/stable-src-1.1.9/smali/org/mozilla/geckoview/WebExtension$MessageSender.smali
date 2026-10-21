.class public Lorg/mozilla/geckoview/WebExtension$MessageSender;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MessageSender"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$MessageSender$EnvType;
    }
.end annotation


# static fields
.field public static final ENV_TYPE_CONTENT_SCRIPT:I = 0x2

.field public static final ENV_TYPE_EXTENSION:I = 0x1

.field static final ENV_TYPE_UNKNOWN:I


# instance fields
.field public final environmentType:I

.field final isTopLevel:Z

.field public final session:Lorg/mozilla/geckoview/GeckoSession;

.field public final url:Ljava/lang/String;

.field public final webExtension:Lorg/mozilla/geckoview/WebExtension;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 6
    .line 7
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    iput-boolean v1, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->isTopLevel:Z

    .line 11
    .line 12
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->url:Ljava/lang/String;

    .line 13
    .line 14
    iput v1, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    .line 15
    .line 16
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;IZ)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 19
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 20
    iput-boolean p5, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->isTopLevel:Z

    .line 21
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->url:Ljava/lang/String;

    .line 22
    iput p4, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    return-void
.end method


# virtual methods
.method public isTopLevel()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/WebExtension$MessageSender;->isTopLevel:Z

    .line 2
    .line 3
    return p0
.end method
