.class public final synthetic Lorg/mozilla/geckoview/p;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic k:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic l:[B

.field public final synthetic m:[B

.field public final synthetic n:[Lv31;

.field public final synthetic o:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic p:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lorg/mozilla/geckoview/p;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p7, p0, Lorg/mozilla/geckoview/p;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 8
    .line 9
    iput-object p1, p0, Lorg/mozilla/geckoview/p;->k:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 10
    .line 11
    iput-object p2, p0, Lorg/mozilla/geckoview/p;->l:[B

    .line 12
    .line 13
    iput-object p3, p0, Lorg/mozilla/geckoview/p;->m:[B

    .line 14
    .line 15
    iput-object p4, p0, Lorg/mozilla/geckoview/p;->n:[Lv31;

    .line 16
    .line 17
    iput-object p5, p0, Lorg/mozilla/geckoview/p;->o:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 18
    .line 19
    iput-object p6, p0, Lorg/mozilla/geckoview/p;->p:Ljava/lang/Object;

    .line 20
    .line 21
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;[Lv31;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 1

    .line 22
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/p;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lorg/mozilla/geckoview/p;->l:[B

    iput-object p2, p0, Lorg/mozilla/geckoview/p;->n:[Lv31;

    iput-object p1, p0, Lorg/mozilla/geckoview/p;->k:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p4, p0, Lorg/mozilla/geckoview/p;->o:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p5, p0, Lorg/mozilla/geckoview/p;->j:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p6, p0, Lorg/mozilla/geckoview/p;->m:[B

    iput-object p7, p0, Lorg/mozilla/geckoview/p;->p:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lorg/mozilla/geckoview/p;->c:I

    .line 4
    .line 5
    iget-object v2, v0, Lorg/mozilla/geckoview/p;->p:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    move-object v9, v2

    .line 11
    check-cast v9, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    move-object/from16 v10, p1

    .line 14
    .line 15
    check-cast v10, Ljava/lang/Throwable;

    .line 16
    .line 17
    iget-object v3, v0, Lorg/mozilla/geckoview/p;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 18
    .line 19
    iget-object v4, v0, Lorg/mozilla/geckoview/p;->k:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 20
    .line 21
    iget-object v5, v0, Lorg/mozilla/geckoview/p;->l:[B

    .line 22
    .line 23
    iget-object v6, v0, Lorg/mozilla/geckoview/p;->m:[B

    .line 24
    .line 25
    iget-object v7, v0, Lorg/mozilla/geckoview/p;->n:[Lv31;

    .line 26
    .line 27
    iget-object v8, v0, Lorg/mozilla/geckoview/p;->o:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 28
    .line 29
    invoke-static/range {v3 .. v10}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->a(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :pswitch_0
    move-object/from16 v18, v2

    .line 34
    .line 35
    check-cast v18, Ljava/lang/String;

    .line 36
    .line 37
    move-object/from16 v11, p1

    .line 38
    .line 39
    check-cast v11, Ljava/lang/Boolean;

    .line 40
    .line 41
    iget-object v12, v0, Lorg/mozilla/geckoview/p;->l:[B

    .line 42
    .line 43
    iget-object v13, v0, Lorg/mozilla/geckoview/p;->n:[Lv31;

    .line 44
    .line 45
    iget-object v14, v0, Lorg/mozilla/geckoview/p;->k:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 46
    .line 47
    iget-object v15, v0, Lorg/mozilla/geckoview/p;->o:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 48
    .line 49
    iget-object v1, v0, Lorg/mozilla/geckoview/p;->j:Lorg/mozilla/geckoview/GeckoResult;

    .line 50
    .line 51
    iget-object v0, v0, Lorg/mozilla/geckoview/p;->m:[B

    .line 52
    .line 53
    move-object/from16 v17, v0

    .line 54
    .line 55
    move-object/from16 v16, v1

    .line 56
    .line 57
    invoke-static/range {v11 .. v18}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->q(Ljava/lang/Boolean;[B[Lv31;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
