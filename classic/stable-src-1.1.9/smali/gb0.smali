.class public final synthetic Lgb0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:J

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;)V
    .locals 1

    .line 14
    const/4 v0, 0x0

    iput v0, p0, Lgb0;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgb0;->k:Ljava/lang/Object;

    iput-wide p2, p0, Lgb0;->j:J

    iput-object p4, p0, Lgb0;->l:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lqz0;Ljava/lang/Object;J)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lgb0;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lgb0;->k:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lgb0;->l:Ljava/lang/Object;

    .line 10
    .line 11
    iput-wide p3, p0, Lgb0;->j:J

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget v0, p0, Lgb0;->c:I

    .line 2
    .line 3
    iget-wide v1, p0, Lgb0;->j:J

    .line 4
    .line 5
    iget-object v3, p0, Lgb0;->l:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object p0, p0, Lgb0;->k:Ljava/lang/Object;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    check-cast p0, Lqz0;

    .line 13
    .line 14
    iget-object p0, p0, Lqz0;->k:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Lb21;

    .line 17
    .line 18
    sget-object v0, Lb11;->a:Ljava/lang/String;

    .line 19
    .line 20
    check-cast p0, Llu;

    .line 21
    .line 22
    iget-object p0, p0, Llu;->c:Lqu;

    .line 23
    .line 24
    iget-object v0, p0, Lqu;->r:Ltm;

    .line 25
    .line 26
    invoke-virtual {v0}, Ltm;->k()Lx3;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    new-instance v5, Laa;

    .line 31
    .line 32
    invoke-direct {v5, v4, v3, v1, v2}, Laa;-><init>(Lx3;Ljava/lang/Object;J)V

    .line 33
    .line 34
    .line 35
    const/16 v1, 0x1a

    .line 36
    .line 37
    invoke-virtual {v0, v4, v1, v5}, Ltm;->l(Lx3;ILc80;)V

    .line 38
    .line 39
    .line 40
    iget-object v0, p0, Lqu;->N:Ljava/lang/Object;

    .line 41
    .line 42
    if-ne v0, v3, :cond_0

    .line 43
    .line 44
    iget-object p0, p0, Lqu;->m:Lf80;

    .line 45
    .line 46
    new-instance v0, Lsm;

    .line 47
    .line 48
    const/16 v2, 0x10

    .line 49
    .line 50
    invoke-direct {v0, v2}, Lsm;-><init>(I)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v1, v0}, Lf80;->e(ILc80;)V

    .line 54
    .line 55
    .line 56
    :cond_0
    return-void

    .line 57
    :pswitch_0
    check-cast p0, Lcom/local/deepseekshell/MainActivity;

    .line 58
    .line 59
    check-cast v3, Lorg/json/JSONObject;

    .line 60
    .line 61
    invoke-static {p0, v1, v2, v3}, Lcom/local/deepseekshell/MainActivity;->m0(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;)V

    .line 62
    .line 63
    .line 64
    return-void

    .line 65
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
