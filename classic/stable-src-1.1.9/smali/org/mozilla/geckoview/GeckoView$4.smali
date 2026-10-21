.class Lorg/mozilla/geckoview/GeckoView$4;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoView;->requestNewSurface()V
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
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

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
    .locals 2

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->d(Lorg/mozilla/geckoview/GeckoView;)Lhw0;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v0, v0, Lhw0;->b:Landroid/view/View;

    .line 8
    .line 9
    const/4 v1, 0x4

    .line 10
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 11
    .line 12
    .line 13
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 14
    .line 15
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoView;->d(Lorg/mozilla/geckoview/GeckoView;)Lhw0;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    iget-object p0, p0, Lhw0;->b:Landroid/view/View;

    .line 20
    .line 21
    const/4 v0, 0x0

    .line 22
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 23
    .line 24
    .line 25
    return-void
.end method
