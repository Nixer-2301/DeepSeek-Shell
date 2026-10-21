.class public final synthetic Lcom/local/deepseekshell/i0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/local/deepseekshell/v0;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/e0$e$a;

.field public final synthetic j:Lorg/mozilla/geckoview/WebExtension$Port;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/e0$e$a;Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/i0;->c:Lcom/local/deepseekshell/e0$e$a;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/local/deepseekshell/i0;->j:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final postMessage(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/i0;->c:Lcom/local/deepseekshell/e0$e$a;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/local/deepseekshell/i0;->j:Lorg/mozilla/geckoview/WebExtension$Port;

    .line 4
    .line 5
    invoke-static {v0, p0, p1}, Lcom/local/deepseekshell/e0$e$a;->a(Lcom/local/deepseekshell/e0$e$a;Lorg/mozilla/geckoview/WebExtension$Port;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
