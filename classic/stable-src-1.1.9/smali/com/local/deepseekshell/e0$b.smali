.class Lcom/local/deepseekshell/e0$b;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/e0;-><init>(Landroid/content/Context;Ljava/lang/String;ZLcom/local/deepseekshell/i1;Ljava/lang/String;Lcom/local/deepseekshell/e0$g;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/local/deepseekshell/e0$g;

.field final synthetic b:Lcom/local/deepseekshell/e0;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/e0;Lcom/local/deepseekshell/e0$g;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/e0$b;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/local/deepseekshell/e0$b;->a:Lcom/local/deepseekshell/e0$g;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public onPageStart(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 4

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/e0$b;->b:Lcom/local/deepseekshell/e0;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->q(Lcom/local/deepseekshell/e0;)J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    const-wide/16 v2, 0x1

    .line 8
    .line 9
    add-long/2addr v0, v2

    .line 10
    invoke-static {p1, v0, v1}, Lcom/local/deepseekshell/e0;->y(Lcom/local/deepseekshell/e0;J)V

    .line 11
    .line 12
    .line 13
    iget-object p1, p0, Lcom/local/deepseekshell/e0$b;->b:Lcom/local/deepseekshell/e0;

    .line 14
    .line 15
    invoke-static {p1, p2}, Lcom/local/deepseekshell/e0;->w(Lcom/local/deepseekshell/e0;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    iget-object p1, p0, Lcom/local/deepseekshell/e0$b;->b:Lcom/local/deepseekshell/e0;

    .line 19
    .line 20
    invoke-static {p1}, Lcom/local/deepseekshell/e0;->E(Lcom/local/deepseekshell/e0;)V

    .line 21
    .line 22
    .line 23
    iget-object p0, p0, Lcom/local/deepseekshell/e0$b;->a:Lcom/local/deepseekshell/e0$g;

    .line 24
    .line 25
    invoke-interface {p0}, Lcom/local/deepseekshell/e0$g;->a()V

    .line 26
    .line 27
    .line 28
    return-void
.end method
