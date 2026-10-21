.class public final synthetic Ls90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Z

.field public final synthetic k:J


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;ZJ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ls90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-boolean p2, p0, Ls90;->j:Z

    .line 7
    .line 8
    iput-wide p3, p0, Ls90;->k:J

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Ls90;->j:Z

    .line 2
    .line 3
    iget-wide v1, p0, Ls90;->k:J

    .line 4
    .line 5
    iget-object p0, p0, Ls90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    invoke-static {p0, v0, v1, v2}, Lcom/local/deepseekshell/MainActivity;->E0(Lcom/local/deepseekshell/MainActivity;ZJ)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
