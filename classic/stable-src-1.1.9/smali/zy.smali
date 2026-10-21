.class public final synthetic Lzy;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;

.field public final synthetic m:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 16
    iput p1, p0, Lzy;->c:I

    iput-object p2, p0, Lzy;->j:Ljava/lang/Object;

    iput-object p3, p0, Lzy;->k:Ljava/lang/Object;

    iput-object p4, p0, Lzy;->l:Ljava/lang/Object;

    iput-object p5, p0, Lzy;->m:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lzy;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lzy;->k:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lzy;->l:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p3, p0, Lzy;->m:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object p4, p0, Lzy;->j:Ljava/lang/Object;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Lzy;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lzy;->m:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lzy;->l:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object v3, p0, Lzy;->k:Ljava/lang/Object;

    .line 8
    .line 9
    iget-object p0, p0, Lzy;->j:Ljava/lang/Object;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    check-cast p0, Lcom/local/deepseekshell/MainActivity;

    .line 15
    .line 16
    check-cast v3, Ljava/lang/String;

    .line 17
    .line 18
    check-cast v2, Ljava/lang/String;

    .line 19
    .line 20
    check-cast v1, Landroid/net/Uri;

    .line 21
    .line 22
    invoke-static {p0, v3, v2, v1}, Lcom/local/deepseekshell/MainActivity;->n(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_0
    check-cast v3, Lorg/mozilla/geckoview/GeckoSession;

    .line 27
    .line 28
    check-cast v2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 29
    .line 30
    check-cast v1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    .line 31
    .line 32
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 33
    .line 34
    invoke-static {v3, v2, v1, p0}, Lorg/mozilla/geckoview/GeckoSession;->i(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_1
    check-cast p0, Lorg/mozilla/geckoview/GeckoResult;

    .line 39
    .line 40
    check-cast v3, Lorg/mozilla/geckoview/GeckoResult;

    .line 41
    .line 42
    check-cast v2, Lorg/mozilla/geckoview/GeckoResult$OnValueListener;

    .line 43
    .line 44
    check-cast v1, Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;

    .line 45
    .line 46
    invoke-static {p0, v3, v2, v1}, Lorg/mozilla/geckoview/GeckoResult;->c(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    nop

    .line 51
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
