.class public final synthetic Liz;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:Lorg/mozilla/geckoview/GeckoSession;

.field public final synthetic j:Z

.field public final synthetic k:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

.field public final synthetic l:Lorg/mozilla/geckoview/GeckoSession$Loader;

.field public final synthetic m:I


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Liz;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 5
    .line 6
    iput-boolean p2, p0, Liz;->j:Z

    .line 7
    .line 8
    iput-object p3, p0, Liz;->k:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 9
    .line 10
    iput-object p4, p0, Liz;->l:Lorg/mozilla/geckoview/GeckoSession$Loader;

    .line 11
    .line 12
    iput p5, p0, Liz;->m:I

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 6

    .line 1
    iget v4, p0, Liz;->m:I

    .line 2
    .line 3
    move-object v5, p1

    .line 4
    check-cast v5, Lorg/mozilla/geckoview/AllowOrDeny;

    .line 5
    .line 6
    iget-object v0, p0, Liz;->c:Lorg/mozilla/geckoview/GeckoSession;

    .line 7
    .line 8
    iget-boolean v1, p0, Liz;->j:Z

    .line 9
    .line 10
    iget-object v2, p0, Liz;->k:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 11
    .line 12
    iget-object v3, p0, Liz;->l:Lorg/mozilla/geckoview/GeckoSession$Loader;

    .line 13
    .line 14
    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoSession;->e(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
