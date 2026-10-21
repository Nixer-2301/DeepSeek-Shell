.class Lorg/mozilla/geckoview/WebExtension$MenuItem;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MenuItem"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$MenuItem$MenuType;,
        Lorg/mozilla/geckoview/WebExtension$MenuItem$Type;
    }
.end annotation


# instance fields
.field final checked:Z

.field final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension$MenuItem;",
            ">;"
        }
    .end annotation
.end field

.field final contexts:I

.field final icon:Lorg/mozilla/geckoview/Image;

.field final id:Ljava/lang/String;

.field final mExtension:Lorg/mozilla/geckoview/WebExtension;

.field final title:Ljava/lang/String;

.field final type:I

.field final visible:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "title"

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
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->title:Ljava/lang/String;

    .line 12
    .line 13
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 14
    .line 15
    const-string p1, "checked"

    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->checked:Z

    .line 23
    .line 24
    const-string p1, "visible"

    .line 25
    .line 26
    const/4 v2, 0x1

    .line 27
    invoke-virtual {p2, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->visible:Z

    .line 32
    .line 33
    const-string p1, "id"

    .line 34
    .line 35
    invoke-virtual {p2, p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->id:Ljava/lang/String;

    .line 40
    .line 41
    const-string p1, "contexts"

    .line 42
    .line 43
    invoke-virtual {p2, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 44
    .line 45
    .line 46
    move-result p1

    .line 47
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->contexts:I

    .line 48
    .line 49
    const-string p1, "type"

    .line 50
    .line 51
    invoke-virtual {p2, v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 52
    .line 53
    .line 54
    move-result p1

    .line 55
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->type:I

    .line 56
    .line 57
    new-instance p1, Ljava/util/ArrayList;

    .line 58
    .line 59
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 60
    .line 61
    .line 62
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->children:Ljava/util/List;

    .line 63
    .line 64
    const-string p1, "icon"

    .line 65
    .line 66
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    if-eqz v0, :cond_0

    .line 71
    .line 72
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-static {p1}, Lorg/mozilla/geckoview/Image;->fromSizeSrcBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/Image;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->icon:Lorg/mozilla/geckoview/Image;

    .line 81
    .line 82
    return-void

    .line 83
    :cond_0
    iput-object v1, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->icon:Lorg/mozilla/geckoview/Image;

    .line 84
    .line 85
    return-void
.end method


# virtual methods
.method public click()V
    .locals 3

    .line 1
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 5
    .line 6
    .line 7
    const-string v1, "menuId"

    .line 8
    .line 9
    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->id:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$MenuItem;->mExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 15
    .line 16
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    .line 17
    .line 18
    const-string v1, "extensionId"

    .line 19
    .line 20
    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    const-string v1, "GeckoView:WebExtension:MenuClick"

    .line 28
    .line 29
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method
