.class public Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClipboardPermission"
.end annotation


# instance fields
.field public final screenPoint:Landroid/graphics/Point;

.field public final type:I

.field public final uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->uri:Ljava/lang/String;

    const/4 v0, 0x1

    .line 48
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->type:I

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->screenPoint:Landroid/graphics/Point;

    return-void
.end method

.method public synthetic constructor <init>(ILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 50
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "uri"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->uri:Ljava/lang/String;

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->type:I

    .line 15
    .line 16
    const-string v0, "screenPoint"

    .line 17
    .line 18
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    if-nez p1, :cond_0

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    new-instance v1, Landroid/graphics/Point;

    .line 26
    .line 27
    const-string v0, "x"

    .line 28
    .line 29
    const/4 v2, 0x0

    .line 30
    invoke-virtual {p1, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    const-string v3, "y"

    .line 35
    .line 36
    invoke-virtual {p1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    invoke-direct {v1, v0, p1}, Landroid/graphics/Point;-><init>(II)V

    .line 41
    .line 42
    .line 43
    :goto_0
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->screenPoint:Landroid/graphics/Point;

    .line 44
    .line 45
    return-void
.end method
