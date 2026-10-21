.class public final synthetic Llz;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lorg/mozilla/gecko/GeckoThread;

.field public final synthetic k:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;I)V
    .locals 0

    .line 1
    iput p3, p0, Llz;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Llz;->j:Lorg/mozilla/gecko/GeckoThread;

    .line 4
    .line 5
    iput-object p2, p0, Llz;->k:Landroid/content/Context;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget v0, p0, Llz;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Llz;->k:Landroid/content/Context;

    .line 4
    .line 5
    iget-object p0, p0, Llz;->j:Lorg/mozilla/gecko/GeckoThread;

    .line 6
    .line 7
    check-cast p1, Ljava/lang/Void;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoThread;->k:Lde0;

    .line 13
    .line 14
    invoke-virtual {v1, p0}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoThread;->k:Lde0;

    .line 19
    .line 20
    invoke-virtual {v1, p0}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    nop

    .line 25
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
