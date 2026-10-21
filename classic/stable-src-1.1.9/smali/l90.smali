.class public final synthetic Ll90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:J

.field public final synthetic n:Z

.field public final synthetic o:Landroid/widget/TextView;

.field public final synthetic p:Landroid/widget/Button;

.field public final synthetic q:Landroid/widget/Button;

.field public final synthetic r:Landroid/widget/Switch;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZLandroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ll90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Ll90;->j:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Ll90;->k:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Ll90;->l:Ljava/lang/String;

    .line 11
    .line 12
    iput-wide p5, p0, Ll90;->m:J

    .line 13
    .line 14
    iput-boolean p7, p0, Ll90;->n:Z

    .line 15
    .line 16
    iput-object p8, p0, Ll90;->o:Landroid/widget/TextView;

    .line 17
    .line 18
    iput-object p9, p0, Ll90;->p:Landroid/widget/Button;

    .line 19
    .line 20
    iput-object p10, p0, Ll90;->q:Landroid/widget/Button;

    .line 21
    .line 22
    iput-object p11, p0, Ll90;->r:Landroid/widget/Switch;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 1
    iget-object v9, p0, Ll90;->q:Landroid/widget/Button;

    .line 2
    .line 3
    iget-object v10, p0, Ll90;->r:Landroid/widget/Switch;

    .line 4
    .line 5
    iget-object v0, p0, Ll90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-object v1, p0, Ll90;->j:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v2, p0, Ll90;->k:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v3, p0, Ll90;->l:Ljava/lang/String;

    .line 12
    .line 13
    iget-wide v4, p0, Ll90;->m:J

    .line 14
    .line 15
    iget-boolean v6, p0, Ll90;->n:Z

    .line 16
    .line 17
    iget-object v7, p0, Ll90;->o:Landroid/widget/TextView;

    .line 18
    .line 19
    iget-object v8, p0, Ll90;->p:Landroid/widget/Button;

    .line 20
    .line 21
    invoke-static/range {v0 .. v10}, Lcom/local/deepseekshell/MainActivity;->m(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZLandroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Switch;)V

    .line 22
    .line 23
    .line 24
    return-void
.end method
