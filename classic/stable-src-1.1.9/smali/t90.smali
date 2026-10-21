.class public final synthetic Lt90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:J


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;I)V
    .locals 0

    .line 1
    iput p5, p0, Lt90;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lt90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 4
    .line 5
    iput-wide p2, p0, Lt90;->l:J

    .line 6
    .line 7
    iput-object p4, p0, Lt90;->k:Ljava/lang/String;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;JI)V
    .locals 0

    .line 13
    iput p5, p0, Lt90;->c:I

    iput-object p1, p0, Lt90;->j:Lcom/local/deepseekshell/MainActivity;

    iput-object p2, p0, Lt90;->k:Ljava/lang/String;

    iput-wide p3, p0, Lt90;->l:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Lt90;->c:I

    .line 2
    .line 3
    iget-wide v1, p0, Lt90;->l:J

    .line 4
    .line 5
    iget-object v3, p0, Lt90;->k:Ljava/lang/String;

    .line 6
    .line 7
    iget-object p0, p0, Lt90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    invoke-static {v1, v2, p0, v3}, Lcom/local/deepseekshell/MainActivity;->V0(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_0
    invoke-static {v1, v2, p0, v3}, Lcom/local/deepseekshell/MainActivity;->u(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_1
    invoke-static {v1, v2, p0, v3}, Lcom/local/deepseekshell/MainActivity;->L(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_2
    invoke-static {v1, v2, p0, v3}, Lcom/local/deepseekshell/MainActivity;->G(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :pswitch_3
    invoke-static {v1, v2, p0, v3}, Lcom/local/deepseekshell/MainActivity;->L0(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_4
    invoke-static {v1, v2, p0, v3}, Lcom/local/deepseekshell/MainActivity;->h1(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :pswitch_5
    invoke-static {v1, v2, p0, v3}, Lcom/local/deepseekshell/MainActivity;->q(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    :pswitch_6
    invoke-static {v1, v2, p0, v3}, Lcom/local/deepseekshell/MainActivity;->y(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    nop

    .line 45
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
