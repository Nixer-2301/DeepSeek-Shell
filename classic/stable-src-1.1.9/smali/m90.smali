.class public final synthetic Lm90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:J

.field public final synthetic k:Z

.field public final synthetic l:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JZLorg/json/JSONObject;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lm90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-wide p2, p0, Lm90;->j:J

    .line 7
    .line 8
    iput-boolean p4, p0, Lm90;->k:Z

    .line 9
    .line 10
    iput-object p5, p0, Lm90;->l:Lorg/json/JSONObject;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lm90;->k:Z

    .line 2
    .line 3
    iget-object v1, p0, Lm90;->l:Lorg/json/JSONObject;

    .line 4
    .line 5
    iget-object v2, p0, Lm90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-wide v3, p0, Lm90;->j:J

    .line 8
    .line 9
    invoke-static {v2, v3, v4, v0, v1}, Lcom/local/deepseekshell/MainActivity;->E(Lcom/local/deepseekshell/MainActivity;JZLorg/json/JSONObject;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
