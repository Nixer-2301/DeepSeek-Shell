.class public final synthetic Lcom/local/deepseekshell/n0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/local/deepseekshell/i1$a;


# instance fields
.field public final synthetic a:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic b:J

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(JLcom/local/deepseekshell/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lcom/local/deepseekshell/n0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-wide p1, p0, Lcom/local/deepseekshell/n0;->b:J

    .line 7
    .line 8
    iput-object p4, p0, Lcom/local/deepseekshell/n0;->c:Ljava/lang/String;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 3

    .line 1
    iget-wide v0, p0, Lcom/local/deepseekshell/n0;->b:J

    .line 2
    .line 3
    iget-object v2, p0, Lcom/local/deepseekshell/n0;->c:Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/n0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    invoke-static {p0, v0, v1, v2, p1}, Lcom/local/deepseekshell/MainActivity;->Q(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method
