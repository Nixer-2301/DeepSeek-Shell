.class public final synthetic Lcom/local/deepseekshell/s0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Lorg/json/JSONObject;

.field public final synthetic k:Lcom/local/deepseekshell/v0;

.field public final synthetic l:J

.field public final synthetic m:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/s0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/local/deepseekshell/s0;->j:Lorg/json/JSONObject;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/local/deepseekshell/s0;->k:Lcom/local/deepseekshell/v0;

    .line 9
    .line 10
    iput-wide p4, p0, Lcom/local/deepseekshell/s0;->l:J

    .line 11
    .line 12
    iput-object p6, p0, Lcom/local/deepseekshell/s0;->m:Ljava/lang/String;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget-wide v3, p0, Lcom/local/deepseekshell/s0;->l:J

    .line 2
    .line 3
    iget-object v5, p0, Lcom/local/deepseekshell/s0;->m:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v0, p0, Lcom/local/deepseekshell/s0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-object v1, p0, Lcom/local/deepseekshell/s0;->j:Lorg/json/JSONObject;

    .line 8
    .line 9
    iget-object v2, p0, Lcom/local/deepseekshell/s0;->k:Lcom/local/deepseekshell/v0;

    .line 10
    .line 11
    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/MainActivity;->M0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
