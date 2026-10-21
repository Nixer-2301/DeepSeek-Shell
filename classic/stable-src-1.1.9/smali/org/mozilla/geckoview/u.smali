.class public final synthetic Lorg/mozilla/geckoview/u;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;

.field public final synthetic j:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic k:[B

.field public final synthetic l:[Lv31;

.field public final synthetic m:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic n:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/u;->c:Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/u;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/u;->k:[B

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/u;->l:[Lv31;

    .line 11
    .line 12
    iput-object p5, p0, Lorg/mozilla/geckoview/u;->m:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 13
    .line 14
    iput-object p6, p0, Lorg/mozilla/geckoview/u;->n:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/u;->c:Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;

    .line 2
    .line 3
    iget-object v4, p0, Lorg/mozilla/geckoview/u;->m:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    iget-object v5, p0, Lorg/mozilla/geckoview/u;->n:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/u;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 8
    .line 9
    iget-object v2, p0, Lorg/mozilla/geckoview/u;->k:[B

    .line 10
    .line 11
    iget-object v3, p0, Lorg/mozilla/geckoview/u;->l:[Lv31;

    .line 12
    .line 13
    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->z(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
