.class public final synthetic Lcom/local/deepseekshell/l0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic b:Lcom/local/deepseekshell/MainActivity$f;

.field public final synthetic c:J

.field public final synthetic d:[J

.field public final synthetic e:Lcom/local/deepseekshell/v0;

.field public final synthetic f:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/MainActivity$f;J[JLcom/local/deepseekshell/v0;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/l0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/local/deepseekshell/l0;->b:Lcom/local/deepseekshell/MainActivity$f;

    .line 7
    .line 8
    iput-wide p3, p0, Lcom/local/deepseekshell/l0;->c:J

    .line 9
    .line 10
    iput-object p5, p0, Lcom/local/deepseekshell/l0;->d:[J

    .line 11
    .line 12
    iput-object p6, p0, Lcom/local/deepseekshell/l0;->e:Lcom/local/deepseekshell/v0;

    .line 13
    .line 14
    iput-object p7, p0, Lcom/local/deepseekshell/l0;->f:Ljava/lang/String;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 8

    .line 1
    iget-object v6, p0, Lcom/local/deepseekshell/l0;->f:Ljava/lang/String;

    .line 2
    .line 3
    move-object v7, p1

    .line 4
    check-cast v7, Ljava/lang/String;

    .line 5
    .line 6
    iget-object v0, p0, Lcom/local/deepseekshell/l0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/local/deepseekshell/l0;->b:Lcom/local/deepseekshell/MainActivity$f;

    .line 9
    .line 10
    iget-wide v2, p0, Lcom/local/deepseekshell/l0;->c:J

    .line 11
    .line 12
    iget-object v4, p0, Lcom/local/deepseekshell/l0;->d:[J

    .line 13
    .line 14
    iget-object v5, p0, Lcom/local/deepseekshell/l0;->e:Lcom/local/deepseekshell/v0;

    .line 15
    .line 16
    invoke-static/range {v0 .. v7}, Lcom/local/deepseekshell/MainActivity;->V(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/MainActivity$f;J[JLcom/local/deepseekshell/v0;Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
