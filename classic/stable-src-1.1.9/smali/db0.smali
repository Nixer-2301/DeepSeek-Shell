.class public final synthetic Ldb0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:J

.field public final synthetic k:Landroid/widget/Button;

.field public final synthetic l:Landroid/widget/Button;

.field public final synthetic m:Landroid/widget/Switch;

.field public final synthetic n:Landroid/widget/TextView;

.field public final synthetic o:Ljava/lang/String;

.field public final synthetic p:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLandroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ldb0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-wide p2, p0, Ldb0;->j:J

    .line 7
    .line 8
    iput-object p4, p0, Ldb0;->k:Landroid/widget/Button;

    .line 9
    .line 10
    iput-object p5, p0, Ldb0;->l:Landroid/widget/Button;

    .line 11
    .line 12
    iput-object p6, p0, Ldb0;->m:Landroid/widget/Switch;

    .line 13
    .line 14
    iput-object p7, p0, Ldb0;->n:Landroid/widget/TextView;

    .line 15
    .line 16
    iput-object p8, p0, Ldb0;->o:Ljava/lang/String;

    .line 17
    .line 18
    iput-object p9, p0, Ldb0;->p:Ljava/lang/String;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 11

    .line 1
    iget-object v7, p0, Ldb0;->o:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v8, p0, Ldb0;->p:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v0, p0, Ldb0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-wide v1, p0, Ldb0;->j:J

    .line 8
    .line 9
    iget-object v3, p0, Ldb0;->k:Landroid/widget/Button;

    .line 10
    .line 11
    iget-object v4, p0, Ldb0;->l:Landroid/widget/Button;

    .line 12
    .line 13
    iget-object v5, p0, Ldb0;->m:Landroid/widget/Switch;

    .line 14
    .line 15
    iget-object v6, p0, Ldb0;->n:Landroid/widget/TextView;

    .line 16
    .line 17
    move-object v9, p1

    .line 18
    move v10, p2

    .line 19
    invoke-static/range {v0 .. v10}, Lcom/local/deepseekshell/MainActivity;->v(Lcom/local/deepseekshell/MainActivity;JLandroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    .line 20
    .line 21
    .line 22
    return-void
.end method
