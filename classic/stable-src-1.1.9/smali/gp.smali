.class public final synthetic Lgp;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:I

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 14
    iput p2, p0, Lgp;->c:I

    iput-object p3, p0, Lgp;->k:Ljava/lang/Object;

    iput p1, p0, Lgp;->j:I

    iput-object p4, p0, Lgp;->l:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lgp;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lgp;->k:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lgp;->l:Ljava/lang/Object;

    .line 10
    .line 11
    iput p3, p0, Lgp;->j:I

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Lgp;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lgp;->l:Ljava/lang/Object;

    .line 4
    .line 5
    iget v2, p0, Lgp;->j:I

    .line 6
    .line 7
    iget-object p0, p0, Lgp;->k:Ljava/lang/Object;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    check-cast p0, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 13
    .line 14
    check-cast v1, Lc80;

    .line 15
    .line 16
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_2

    .line 25
    .line 26
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Le80;

    .line 31
    .line 32
    iget-boolean v3, v0, Le80;->d:Z

    .line 33
    .line 34
    if-nez v3, :cond_0

    .line 35
    .line 36
    const/4 v3, -0x1

    .line 37
    if-eq v2, v3, :cond_1

    .line 38
    .line 39
    iget-object v3, v0, Le80;->b:Luv;

    .line 40
    .line 41
    invoke-virtual {v3, v2}, Luv;->a(I)V

    .line 42
    .line 43
    .line 44
    :cond_1
    const/4 v3, 0x1

    .line 45
    iput-boolean v3, v0, Le80;->c:Z

    .line 46
    .line 47
    iget-object v0, v0, Le80;->a:Ljava/lang/Object;

    .line 48
    .line 49
    invoke-interface {v1, v0}, Lc80;->invoke(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_2
    return-void

    .line 54
    :pswitch_0
    check-cast p0, Lorg/mozilla/geckoview/GeckoRuntime;

    .line 55
    .line 56
    check-cast v1, Lorg/mozilla/geckoview/GeckoResult;

    .line 57
    .line 58
    invoke-static {p0, v1, v2}, Lorg/mozilla/geckoview/GeckoRuntime;->a(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :pswitch_1
    check-cast p0, Lhp;

    .line 63
    .line 64
    iget-object p0, p0, Lhp;->b:Lml0;

    .line 65
    .line 66
    invoke-interface {p0, v2, v1}, Lml0;->r(ILjava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    nop

    .line 71
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
