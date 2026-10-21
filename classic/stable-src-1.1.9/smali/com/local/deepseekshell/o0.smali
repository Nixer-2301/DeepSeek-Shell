.class public final synthetic Lcom/local/deepseekshell/o0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:J

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Lorg/json/JSONObject;

.field public final synthetic n:Lcom/local/deepseekshell/v0;

.field public final synthetic o:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lcom/local/deepseekshell/o0;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/local/deepseekshell/o0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    iput-wide p2, p0, Lcom/local/deepseekshell/o0;->k:J

    .line 10
    .line 11
    iput-object p4, p0, Lcom/local/deepseekshell/o0;->l:Ljava/lang/String;

    .line 12
    .line 13
    iput-object p5, p0, Lcom/local/deepseekshell/o0;->m:Lorg/json/JSONObject;

    .line 14
    .line 15
    iput-object p6, p0, Lcom/local/deepseekshell/o0;->n:Lcom/local/deepseekshell/v0;

    .line 16
    .line 17
    iput-object p7, p0, Lcom/local/deepseekshell/o0;->o:Ljava/lang/String;

    .line 18
    .line 19
    return-void
.end method

.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/v0;)V
    .locals 1

    .line 20
    const/4 v0, 0x0

    iput v0, p0, Lcom/local/deepseekshell/o0;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/local/deepseekshell/o0;->j:Lcom/local/deepseekshell/MainActivity;

    iput-wide p2, p0, Lcom/local/deepseekshell/o0;->k:J

    iput-object p4, p0, Lcom/local/deepseekshell/o0;->m:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/local/deepseekshell/o0;->l:Ljava/lang/String;

    iput-object p6, p0, Lcom/local/deepseekshell/o0;->o:Ljava/lang/String;

    iput-object p7, p0, Lcom/local/deepseekshell/o0;->n:Lcom/local/deepseekshell/v0;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    .line 1
    iget v0, p0, Lcom/local/deepseekshell/o0;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v6, p0, Lcom/local/deepseekshell/o0;->n:Lcom/local/deepseekshell/v0;

    .line 7
    .line 8
    iget-object v7, p0, Lcom/local/deepseekshell/o0;->o:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v1, p0, Lcom/local/deepseekshell/o0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 11
    .line 12
    iget-wide v2, p0, Lcom/local/deepseekshell/o0;->k:J

    .line 13
    .line 14
    iget-object v4, p0, Lcom/local/deepseekshell/o0;->l:Ljava/lang/String;

    .line 15
    .line 16
    iget-object v5, p0, Lcom/local/deepseekshell/o0;->m:Lorg/json/JSONObject;

    .line 17
    .line 18
    invoke-static/range {v1 .. v7}, Lcom/local/deepseekshell/MainActivity;->g1(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_0
    iget-object v14, p0, Lcom/local/deepseekshell/o0;->o:Ljava/lang/String;

    .line 23
    .line 24
    iget-object v13, p0, Lcom/local/deepseekshell/o0;->n:Lcom/local/deepseekshell/v0;

    .line 25
    .line 26
    iget-object v8, p0, Lcom/local/deepseekshell/o0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 27
    .line 28
    iget-wide v9, p0, Lcom/local/deepseekshell/o0;->k:J

    .line 29
    .line 30
    iget-object v11, p0, Lcom/local/deepseekshell/o0;->l:Ljava/lang/String;

    .line 31
    .line 32
    iget-object v12, p0, Lcom/local/deepseekshell/o0;->m:Lorg/json/JSONObject;

    .line 33
    .line 34
    invoke-static/range {v8 .. v14}, Lcom/local/deepseekshell/MainActivity;->W(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    nop

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
