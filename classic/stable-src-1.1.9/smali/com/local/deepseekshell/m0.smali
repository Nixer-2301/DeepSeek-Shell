.class public final synthetic Lcom/local/deepseekshell/m0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic a:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic b:Lcom/local/deepseekshell/MainActivity$f;

.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/MainActivity$f;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/m0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/local/deepseekshell/m0;->b:Lcom/local/deepseekshell/MainActivity$f;

    .line 7
    .line 8
    iput-wide p3, p0, Lcom/local/deepseekshell/m0;->c:J

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/m0;->b:Lcom/local/deepseekshell/MainActivity$f;

    .line 2
    .line 3
    iget-wide v1, p0, Lcom/local/deepseekshell/m0;->c:J

    .line 4
    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/m0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    invoke-static {p0, v0, v1, v2}, Lcom/local/deepseekshell/MainActivity;->z0(Lcom/local/deepseekshell/MainActivity;Lcom/local/deepseekshell/MainActivity$f;J)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method
