.class public final synthetic Lcom/local/deepseekshell/u0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:J

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Z

.field public final synthetic n:Lorg/json/JSONObject;

.field public final synthetic o:Lcom/local/deepseekshell/v0;

.field public final synthetic p:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/u0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-wide p2, p0, Lcom/local/deepseekshell/u0;->j:J

    .line 7
    .line 8
    iput-object p4, p0, Lcom/local/deepseekshell/u0;->k:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p5, p0, Lcom/local/deepseekshell/u0;->l:Ljava/lang/String;

    .line 11
    .line 12
    iput-boolean p6, p0, Lcom/local/deepseekshell/u0;->m:Z

    .line 13
    .line 14
    iput-object p7, p0, Lcom/local/deepseekshell/u0;->n:Lorg/json/JSONObject;

    .line 15
    .line 16
    iput-object p8, p0, Lcom/local/deepseekshell/u0;->o:Lcom/local/deepseekshell/v0;

    .line 17
    .line 18
    iput-object p9, p0, Lcom/local/deepseekshell/u0;->p:Ljava/lang/String;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 1
    iget-object v7, p0, Lcom/local/deepseekshell/u0;->o:Lcom/local/deepseekshell/v0;

    .line 2
    .line 3
    iget-object v8, p0, Lcom/local/deepseekshell/u0;->p:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v0, p0, Lcom/local/deepseekshell/u0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-wide v1, p0, Lcom/local/deepseekshell/u0;->j:J

    .line 8
    .line 9
    iget-object v3, p0, Lcom/local/deepseekshell/u0;->k:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v4, p0, Lcom/local/deepseekshell/u0;->l:Ljava/lang/String;

    .line 12
    .line 13
    iget-boolean v5, p0, Lcom/local/deepseekshell/u0;->m:Z

    .line 14
    .line 15
    iget-object v6, p0, Lcom/local/deepseekshell/u0;->n:Lorg/json/JSONObject;

    .line 16
    .line 17
    invoke-static/range {v0 .. v8}, Lcom/local/deepseekshell/MainActivity;->t0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lcom/local/deepseekshell/v0;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
