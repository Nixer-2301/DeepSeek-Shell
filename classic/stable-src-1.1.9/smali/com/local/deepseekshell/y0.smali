.class public final synthetic Lcom/local/deepseekshell/y0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/b1;

.field public final synthetic j:Landroid/content/DialogInterface$OnClickListener;

.field public final synthetic k:I


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/b1;Landroid/content/DialogInterface$OnClickListener;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/y0;->c:Lcom/local/deepseekshell/b1;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/local/deepseekshell/y0;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 7
    .line 8
    iput p3, p0, Lcom/local/deepseekshell/y0;->k:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/y0;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 2
    .line 3
    iget v1, p0, Lcom/local/deepseekshell/y0;->k:I

    .line 4
    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/y0;->c:Lcom/local/deepseekshell/b1;

    .line 6
    .line 7
    invoke-static {p0, v0, v1, p1}, Lcom/local/deepseekshell/b1;->a(Lcom/local/deepseekshell/b1;Landroid/content/DialogInterface$OnClickListener;ILandroid/view/View;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
