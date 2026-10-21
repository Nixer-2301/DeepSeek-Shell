.class public final synthetic Lcom/local/deepseekshell/p0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Lcom/local/deepseekshell/v0;

.field public final synthetic k:J

.field public final synthetic l:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/p0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/local/deepseekshell/p0;->j:Lcom/local/deepseekshell/v0;

    .line 7
    .line 8
    iput-wide p3, p0, Lcom/local/deepseekshell/p0;->k:J

    .line 9
    .line 10
    iput-object p5, p0, Lcom/local/deepseekshell/p0;->l:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/p0;->k:J

    .line 2
    .line 3
    iget-object v2, p0, Lcom/local/deepseekshell/p0;->l:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v3, p0, Lcom/local/deepseekshell/p0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/local/deepseekshell/p0;->j:Lcom/local/deepseekshell/v0;

    .line 8
    .line 9
    invoke-static {v3, p0, v0, v1, v2}, Lcom/local/deepseekshell/MainActivity;->d(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/v0;JLjava/lang/String;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
