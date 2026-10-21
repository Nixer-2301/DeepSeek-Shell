.class Lorg/mozilla/geckoview/WebExtension$Menu;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Menu"
.end annotation


# instance fields
.field final extension:Lorg/mozilla/geckoview/WebExtension;

.field final icon:Lorg/mozilla/geckoview/Image;

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension$MenuItem;",
            ">;"
        }
    .end annotation
.end field

.field final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->extension:Lorg/mozilla/geckoview/WebExtension;

    .line 5
    .line 6
    const-string p1, "title"

    .line 7
    .line 8
    const-string v0, ""

    .line 9
    .line 10
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->title:Ljava/lang/String;

    .line 15
    .line 16
    const-string p1, "items"

    .line 17
    .line 18
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->items:Ljava/util/List;

    .line 28
    .line 29
    if-eqz p1, :cond_0

    .line 30
    .line 31
    array-length v0, p1

    .line 32
    const/4 v1, 0x0

    .line 33
    :goto_0
    if-ge v1, v0, :cond_0

    .line 34
    .line 35
    aget-object v2, p1, v1

    .line 36
    .line 37
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->items:Ljava/util/List;

    .line 38
    .line 39
    new-instance v4, Lorg/mozilla/geckoview/WebExtension$MenuItem;

    .line 40
    .line 41
    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->extension:Lorg/mozilla/geckoview/WebExtension;

    .line 42
    .line 43
    invoke-direct {v4, v5, v2}, Lorg/mozilla/geckoview/WebExtension$MenuItem;-><init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 44
    .line 45
    .line 46
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    add-int/lit8 v1, v1, 0x1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    const-string p1, "icon"

    .line 53
    .line 54
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-eqz v0, :cond_1

    .line 59
    .line 60
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    invoke-static {p1}, Lorg/mozilla/geckoview/Image;->fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->icon:Lorg/mozilla/geckoview/Image;

    .line 69
    .line 70
    return-void

    .line 71
    :cond_1
    const/4 p1, 0x0

    .line 72
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->icon:Lorg/mozilla/geckoview/Image;

    .line 73
    .line 74
    return-void
.end method


# virtual methods
.method public hide()V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->extension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 10
    .line 11
    const-string v1, "extensionId"

    .line 12
    .line 13
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const-string v1, "GeckoView:WebExtension:MenuHide"

    .line 21
    .line 22
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public show()V
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$Menu;->extension:Lorg/mozilla/geckoview/WebExtension;

    .line 8
    .line 9
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 10
    .line 11
    const-string v1, "extensionId"

    .line 12
    .line 13
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const-string v1, "GeckoView:WebExtension:MenuShow"

    .line 21
    .line 22
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method
