.class public final synthetic Lcom/local/deepseekshell/l;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/o;

.field public final synthetic j:Landroid/widget/EditText;

.field public final synthetic k:Lcom/local/deepseekshell/k;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/o;Landroid/widget/EditText;Lcom/local/deepseekshell/k;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/local/deepseekshell/l;->c:Lcom/local/deepseekshell/o;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/local/deepseekshell/l;->j:Landroid/widget/EditText;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/local/deepseekshell/l;->k:Lcom/local/deepseekshell/k;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/l;->j:Landroid/widget/EditText;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/local/deepseekshell/l;->k:Lcom/local/deepseekshell/k;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/local/deepseekshell/l;->c:Lcom/local/deepseekshell/o;

    .line 6
    .line 7
    invoke-static {p0, v0, v1, p1, p2}, Lcom/local/deepseekshell/o;->i(Lcom/local/deepseekshell/o;Landroid/widget/EditText;Lcom/local/deepseekshell/k;Landroid/content/DialogInterface;I)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
