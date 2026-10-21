.class public final synthetic Lr90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:J

.field public final synthetic l:Ljava/io/Serializable;

.field public final synthetic m:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/io/Serializable;Ljava/lang/Object;I)V
    .locals 0

    .line 16
    iput p6, p0, Lr90;->c:I

    iput-object p1, p0, Lr90;->j:Lcom/local/deepseekshell/MainActivity;

    iput-wide p2, p0, Lr90;->k:J

    iput-object p4, p0, Lr90;->l:Ljava/io/Serializable;

    iput-object p5, p0, Lr90;->m:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    iput v0, p0, Lr90;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lr90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    iput-wide p2, p0, Lr90;->k:J

    .line 10
    .line 11
    iput-object p4, p0, Lr90;->m:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object p5, p0, Lr90;->l:Ljava/io/Serializable;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    iget v0, p0, Lr90;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lr90;->l:Ljava/io/Serializable;

    .line 4
    .line 5
    iget-object v2, p0, Lr90;->m:Ljava/lang/Object;

    .line 6
    .line 7
    iget-wide v3, p0, Lr90;->k:J

    .line 8
    .line 9
    iget-object p0, p0, Lr90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    check-cast v2, Lorg/json/JSONObject;

    .line 15
    .line 16
    check-cast v1, Ljava/lang/String;

    .line 17
    .line 18
    invoke-static {p0, v3, v4, v2, v1}, Lcom/local/deepseekshell/MainActivity;->S0(Lcom/local/deepseekshell/MainActivity;JLorg/json/JSONObject;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_0
    check-cast v1, Ljava/util/ArrayList;

    .line 23
    .line 24
    check-cast v2, Lorg/json/JSONArray;

    .line 25
    .line 26
    invoke-static {p0, v3, v4, v1, v2}, Lcom/local/deepseekshell/MainActivity;->c(Lcom/local/deepseekshell/MainActivity;JLjava/util/ArrayList;Lorg/json/JSONArray;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :pswitch_1
    check-cast v1, Ljava/lang/String;

    .line 31
    .line 32
    check-cast v2, Ljava/lang/Exception;

    .line 33
    .line 34
    invoke-static {p0, v3, v4, v1, v2}, Lcom/local/deepseekshell/MainActivity;->h0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/Exception;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    nop

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
