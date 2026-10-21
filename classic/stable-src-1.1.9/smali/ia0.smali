.class public final synthetic Lia0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:I

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:J


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;ILjava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lia0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput p2, p0, Lia0;->j:I

    .line 7
    .line 8
    iput-object p3, p0, Lia0;->k:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lia0;->l:Ljava/lang/String;

    .line 11
    .line 12
    iput-wide p5, p0, Lia0;->m:J

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget-object v3, p0, Lia0;->l:Ljava/lang/String;

    .line 2
    .line 3
    iget-wide v4, p0, Lia0;->m:J

    .line 4
    .line 5
    iget-object v0, p0, Lia0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget v1, p0, Lia0;->j:I

    .line 8
    .line 9
    iget-object v2, p0, Lia0;->k:Ljava/lang/String;

    .line 10
    .line 11
    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/MainActivity;->Y0(Lcom/local/deepseekshell/MainActivity;ILjava/lang/String;Ljava/lang/String;J)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
