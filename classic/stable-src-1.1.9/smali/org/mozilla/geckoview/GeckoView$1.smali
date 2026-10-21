.class Lorg/mozilla/geckoview/GeckoView$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$Owner;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$1;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onRelease()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$1;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 2
    .line 3
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->releaseSession()Lorg/mozilla/geckoview/GeckoSession;

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView$1;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 7
    .line 8
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoView;->f(Lorg/mozilla/geckoview/GeckoView;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method
