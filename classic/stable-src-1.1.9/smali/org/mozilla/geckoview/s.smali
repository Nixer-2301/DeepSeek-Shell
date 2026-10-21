.class public final synthetic Lorg/mozilla/geckoview/s;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic k:[B

.field public final synthetic l:[B

.field public final synthetic m:[Lv31;

.field public final synthetic n:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic o:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic p:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lorg/mozilla/geckoview/s;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lorg/mozilla/geckoview/s;->j:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 8
    .line 9
    iput-object p2, p0, Lorg/mozilla/geckoview/s;->k:[B

    .line 10
    .line 11
    iput-object p3, p0, Lorg/mozilla/geckoview/s;->l:[B

    .line 12
    .line 13
    iput-object p4, p0, Lorg/mozilla/geckoview/s;->m:[Lv31;

    .line 14
    .line 15
    iput-object p5, p0, Lorg/mozilla/geckoview/s;->n:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    iput-object p6, p0, Lorg/mozilla/geckoview/s;->p:Ljava/lang/Object;

    .line 18
    .line 19
    iput-object p7, p0, Lorg/mozilla/geckoview/s;->o:Lorg/mozilla/geckoview/GeckoResult;

    .line 20
    .line 21
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;[Lv31;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 1

    .line 22
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/s;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/s;->j:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p2, p0, Lorg/mozilla/geckoview/s;->m:[Lv31;

    iput-object p3, p0, Lorg/mozilla/geckoview/s;->k:[B

    iput-object p4, p0, Lorg/mozilla/geckoview/s;->n:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p5, p0, Lorg/mozilla/geckoview/s;->o:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p6, p0, Lorg/mozilla/geckoview/s;->l:[B

    iput-object p7, p0, Lorg/mozilla/geckoview/s;->p:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lorg/mozilla/geckoview/s;->c:I

    .line 4
    .line 5
    iget-object v2, v0, Lorg/mozilla/geckoview/s;->p:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    move-object v8, v2

    .line 11
    check-cast v8, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    iget-object v9, v0, Lorg/mozilla/geckoview/s;->o:Lorg/mozilla/geckoview/GeckoResult;

    .line 14
    .line 15
    iget-object v3, v0, Lorg/mozilla/geckoview/s;->j:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 16
    .line 17
    iget-object v4, v0, Lorg/mozilla/geckoview/s;->k:[B

    .line 18
    .line 19
    iget-object v5, v0, Lorg/mozilla/geckoview/s;->l:[B

    .line 20
    .line 21
    iget-object v6, v0, Lorg/mozilla/geckoview/s;->m:[Lv31;

    .line 22
    .line 23
    iget-object v7, v0, Lorg/mozilla/geckoview/s;->n:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 24
    .line 25
    invoke-static/range {v3 .. v9}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->B(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :pswitch_0
    iget-object v15, v0, Lorg/mozilla/geckoview/s;->l:[B

    .line 30
    .line 31
    move-object/from16 v16, v2

    .line 32
    .line 33
    check-cast v16, Ljava/lang/String;

    .line 34
    .line 35
    iget-object v10, v0, Lorg/mozilla/geckoview/s;->j:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 36
    .line 37
    iget-object v11, v0, Lorg/mozilla/geckoview/s;->m:[Lv31;

    .line 38
    .line 39
    iget-object v12, v0, Lorg/mozilla/geckoview/s;->k:[B

    .line 40
    .line 41
    iget-object v13, v0, Lorg/mozilla/geckoview/s;->n:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 42
    .line 43
    iget-object v14, v0, Lorg/mozilla/geckoview/s;->o:Lorg/mozilla/geckoview/GeckoResult;

    .line 44
    .line 45
    invoke-static/range {v10 .. v16}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->h(Lorg/mozilla/gecko/util/GeckoBundle;[Lv31;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
