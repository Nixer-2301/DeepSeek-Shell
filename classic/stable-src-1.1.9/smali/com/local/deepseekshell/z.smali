.class public final synthetic Lcom/local/deepseekshell/z;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/a0;

.field public final synthetic j:Lcom/local/deepseekshell/a0$a;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/a0;Lcom/local/deepseekshell/a0$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/z;->c:Lcom/local/deepseekshell/a0;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/local/deepseekshell/z;->j:Lcom/local/deepseekshell/a0$a;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/z;->c:Lcom/local/deepseekshell/a0;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/local/deepseekshell/z;->j:Lcom/local/deepseekshell/a0$a;

    .line 4
    .line 5
    invoke-static {v0, p0, p1, p2}, Lcom/local/deepseekshell/a0;->e(Lcom/local/deepseekshell/a0;Lcom/local/deepseekshell/a0$a;Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method
