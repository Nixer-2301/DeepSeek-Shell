.class public final synthetic Lorg/mozilla/geckoview/t;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic j:[B

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic m:[B

.field public final synthetic n:[B

.field public final synthetic o:[Lv31;

.field public final synthetic p:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic q:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/t;->c:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/t;->j:[B

    .line 7
    .line 8
    iput-object p3, p0, Lorg/mozilla/geckoview/t;->k:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lorg/mozilla/geckoview/t;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 11
    .line 12
    iput-object p5, p0, Lorg/mozilla/geckoview/t;->m:[B

    .line 13
    .line 14
    iput-object p6, p0, Lorg/mozilla/geckoview/t;->n:[B

    .line 15
    .line 16
    iput-object p7, p0, Lorg/mozilla/geckoview/t;->o:[Lv31;

    .line 17
    .line 18
    iput-object p8, p0, Lorg/mozilla/geckoview/t;->p:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 19
    .line 20
    iput-object p9, p0, Lorg/mozilla/geckoview/t;->q:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 21
    .line 22
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 1
    iget-object v7, p0, Lorg/mozilla/geckoview/t;->p:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2
    .line 3
    iget-object v8, p0, Lorg/mozilla/geckoview/t;->q:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 4
    .line 5
    iget-object v0, p0, Lorg/mozilla/geckoview/t;->c:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    iget-object v1, p0, Lorg/mozilla/geckoview/t;->j:[B

    .line 8
    .line 9
    iget-object v2, p0, Lorg/mozilla/geckoview/t;->k:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v3, p0, Lorg/mozilla/geckoview/t;->l:Lorg/mozilla/geckoview/GeckoResult;

    .line 12
    .line 13
    iget-object v4, p0, Lorg/mozilla/geckoview/t;->m:[B

    .line 14
    .line 15
    iget-object v5, p0, Lorg/mozilla/geckoview/t;->n:[B

    .line 16
    .line 17
    iget-object v6, p0, Lorg/mozilla/geckoview/t;->o:[Lv31;

    .line 18
    .line 19
    invoke-static/range {v0 .. v8}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->b(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method
