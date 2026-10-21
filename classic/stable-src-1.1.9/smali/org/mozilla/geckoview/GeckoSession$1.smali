.class Lorg/mozilla/geckoview/GeckoSession$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$1;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$1;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->l(Lorg/mozilla/geckoview/GeckoSession;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$1;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 10
    .line 11
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 12
    .line 13
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->notifyMemoryPressure()V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method
