.class public final synthetic Lorg/mozilla/geckoview/w;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic j:[B

.field public final synthetic k:[Lv31;

.field public final synthetic l:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic m:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/w;->c:Lorg/mozilla/geckoview/GeckoResult;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/w;->j:[B

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/w;->k:[Lv31;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/w;->l:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    iput-object p5, p0, Lorg/mozilla/geckoview/w;->m:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 6

    .line 1
    iget-object v5, p0, Lorg/mozilla/geckoview/w;->m:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    move-object v0, p1

    .line 4
    check-cast v0, Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;

    .line 5
    .line 6
    iget-object v1, p0, Lorg/mozilla/geckoview/w;->c:Lorg/mozilla/geckoview/GeckoResult;

    .line 7
    .line 8
    iget-object v2, p0, Lorg/mozilla/geckoview/w;->j:[B

    .line 9
    .line 10
    iget-object v3, p0, Lorg/mozilla/geckoview/w;->k:[Lv31;

    .line 11
    .line 12
    iget-object v4, p0, Lorg/mozilla/geckoview/w;->l:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 13
    .line 14
    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->c(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
