.class public final synthetic Lorg/mozilla/geckoview/v;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Ljava/lang/Boolean;

.field public final synthetic j:[B

.field public final synthetic k:[Lv31;

.field public final synthetic l:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic m:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic n:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic o:[B

.field public final synthetic p:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Boolean;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/v;->c:Ljava/lang/Boolean;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/v;->j:[B

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/v;->k:[Lv31;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/v;->l:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    iput-object p5, p0, Lorg/mozilla/geckoview/v;->m:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 13
    .line 14
    iput-object p6, p0, Lorg/mozilla/geckoview/v;->n:Lorg/mozilla/geckoview/GeckoResult;

    .line 15
    .line 16
    iput-object p7, p0, Lorg/mozilla/geckoview/v;->o:[B

    .line 17
    .line 18
    iput-object p8, p0, Lorg/mozilla/geckoview/v;->p:Ljava/lang/String;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget-object v6, p0, Lorg/mozilla/geckoview/v;->o:[B

    .line 2
    .line 3
    iget-object v7, p0, Lorg/mozilla/geckoview/v;->p:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v0, p0, Lorg/mozilla/geckoview/v;->c:Ljava/lang/Boolean;

    .line 6
    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/v;->j:[B

    .line 8
    .line 9
    iget-object v2, p0, Lorg/mozilla/geckoview/v;->k:[Lv31;

    .line 10
    .line 11
    iget-object v3, p0, Lorg/mozilla/geckoview/v;->l:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    iget-object v4, p0, Lorg/mozilla/geckoview/v;->m:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 14
    .line 15
    iget-object v5, p0, Lorg/mozilla/geckoview/v;->n:Lorg/mozilla/geckoview/GeckoResult;

    .line 16
    .line 17
    invoke-static/range {v0 .. v7}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->s(Ljava/lang/Boolean;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
