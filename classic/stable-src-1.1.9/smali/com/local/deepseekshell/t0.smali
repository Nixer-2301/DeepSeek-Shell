.class public final synthetic Lcom/local/deepseekshell/t0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Lcom/local/deepseekshell/v0;

.field public final synthetic k:J

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Ljava/lang/String;

.field public final synthetic n:Lcom/local/deepseekshell/MainActivity$f;

.field public final synthetic o:Lorg/json/JSONObject;

.field public final synthetic p:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/MainActivity$f;Lorg/json/JSONObject;Lorg/json/JSONArray;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/t0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/local/deepseekshell/t0;->j:Lcom/local/deepseekshell/v0;

    .line 7
    .line 8
    iput-wide p3, p0, Lcom/local/deepseekshell/t0;->k:J

    .line 9
    .line 10
    iput-object p5, p0, Lcom/local/deepseekshell/t0;->l:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p6, p0, Lcom/local/deepseekshell/t0;->m:Ljava/lang/String;

    .line 13
    .line 14
    iput-object p7, p0, Lcom/local/deepseekshell/t0;->n:Lcom/local/deepseekshell/MainActivity$f;

    .line 15
    .line 16
    iput-object p8, p0, Lcom/local/deepseekshell/t0;->o:Lorg/json/JSONObject;

    .line 17
    .line 18
    iput-object p9, p0, Lcom/local/deepseekshell/t0;->p:Lorg/json/JSONArray;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 1
    iget-object v7, p0, Lcom/local/deepseekshell/t0;->o:Lorg/json/JSONObject;

    .line 2
    .line 3
    iget-object v8, p0, Lcom/local/deepseekshell/t0;->p:Lorg/json/JSONArray;

    .line 4
    .line 5
    iget-object v0, p0, Lcom/local/deepseekshell/t0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-object v1, p0, Lcom/local/deepseekshell/t0;->j:Lcom/local/deepseekshell/v0;

    .line 8
    .line 9
    iget-wide v2, p0, Lcom/local/deepseekshell/t0;->k:J

    .line 10
    .line 11
    iget-object v4, p0, Lcom/local/deepseekshell/t0;->l:Ljava/lang/String;

    .line 12
    .line 13
    iget-object v5, p0, Lcom/local/deepseekshell/t0;->m:Ljava/lang/String;

    .line 14
    .line 15
    iget-object v6, p0, Lcom/local/deepseekshell/t0;->n:Lcom/local/deepseekshell/MainActivity$f;

    .line 16
    .line 17
    invoke-static/range {v0 .. v8}, Lcom/local/deepseekshell/MainActivity;->f0(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/v0;JLjava/lang/String;Ljava/lang/String;Lcom/local/deepseekshell/MainActivity$f;Lorg/json/JSONObject;Lorg/json/JSONArray;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
