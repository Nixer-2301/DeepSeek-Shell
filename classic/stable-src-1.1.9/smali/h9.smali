.class public final synthetic Lh9;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Z

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ZI)V
    .locals 0

    .line 12
    iput p3, p0, Lh9;->c:I

    iput-object p1, p0, Lh9;->k:Ljava/lang/Object;

    iput-boolean p2, p0, Lh9;->j:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lup0;Ljava/io/IOException;Z)V
    .locals 0

    .line 1
    const/4 p2, 0x2

    .line 2
    iput p2, p0, Lh9;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lh9;->k:Ljava/lang/Object;

    .line 8
    .line 9
    iput-boolean p3, p0, Lh9;->j:Z

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget v0, p0, Lh9;->c:I

    .line 2
    .line 3
    iget-boolean v1, p0, Lh9;->j:Z

    .line 4
    .line 5
    iget-object p0, p0, Lh9;->k:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Lup0;

    .line 11
    .line 12
    iget-object p0, p0, Lup0;->j:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Lnu0;

    .line 15
    .line 16
    iget-object p0, p0, Lnu0;->e:Lor1;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    iget-object p0, p0, Lor1;->j:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p0, Lh10;

    .line 24
    .line 25
    iget-boolean v0, p0, Lh10;->k:Z

    .line 26
    .line 27
    invoke-static {v0}, Lza2;->p(Z)V

    .line 28
    .line 29
    .line 30
    if-eqz v1, :cond_0

    .line 31
    .line 32
    iget-object v0, p0, Lh10;->m:Lv40;

    .line 33
    .line 34
    if-nez v0, :cond_0

    .line 35
    .line 36
    invoke-virtual {p0}, Lh10;->f()V

    .line 37
    .line 38
    .line 39
    :cond_0
    return-void

    .line 40
    :pswitch_0
    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 41
    .line 42
    invoke-static {p0, v1}, Lorg/mozilla/geckoview/GeckoSession;->c(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :pswitch_1
    check-cast p0, Lm5;

    .line 47
    .line 48
    iget-object p0, p0, Lm5;->k:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast p0, Llu;

    .line 51
    .line 52
    sget-object v0, Lb11;->a:Ljava/lang/String;

    .line 53
    .line 54
    iget-object p0, p0, Llu;->c:Lqu;

    .line 55
    .line 56
    iget-boolean v0, p0, Lqu;->S:Z

    .line 57
    .line 58
    if-ne v0, v1, :cond_1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_1
    iput-boolean v1, p0, Lqu;->S:Z

    .line 62
    .line 63
    iget-object p0, p0, Lqu;->m:Lf80;

    .line 64
    .line 65
    new-instance v0, Lku;

    .line 66
    .line 67
    invoke-direct {v0, v1}, Lku;-><init>(Z)V

    .line 68
    .line 69
    .line 70
    const/16 v1, 0x17

    .line 71
    .line 72
    invoke-virtual {p0, v1, v0}, Lf80;->e(ILc80;)V

    .line 73
    .line 74
    .line 75
    :goto_0
    return-void

    .line 76
    nop

    .line 77
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
