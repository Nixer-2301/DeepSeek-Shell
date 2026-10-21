.class public final synthetic Lib0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Landroid/app/AlertDialog;

.field public final synthetic k:J

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Ljava/util/Set;

.field public final synthetic n:[Z

.field public final synthetic o:Ljava/lang/String;

.field public final synthetic p:Ljava/util/ArrayList;

.field public final synthetic q:Ljava/util/ArrayList;

.field public final synthetic r:Landroid/widget/ArrayAdapter;

.field public final synthetic s:Landroid/widget/Spinner;

.field public final synthetic t:Landroid/widget/Button;

.field public final synthetic u:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lib0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lib0;->j:Landroid/app/AlertDialog;

    .line 7
    .line 8
    iput-wide p3, p0, Lib0;->k:J

    .line 9
    .line 10
    iput-object p5, p0, Lib0;->l:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p6, p0, Lib0;->m:Ljava/util/Set;

    .line 13
    .line 14
    iput-object p7, p0, Lib0;->n:[Z

    .line 15
    .line 16
    iput-object p8, p0, Lib0;->o:Ljava/lang/String;

    .line 17
    .line 18
    iput-object p9, p0, Lib0;->p:Ljava/util/ArrayList;

    .line 19
    .line 20
    iput-object p10, p0, Lib0;->q:Ljava/util/ArrayList;

    .line 21
    .line 22
    iput-object p11, p0, Lib0;->r:Landroid/widget/ArrayAdapter;

    .line 23
    .line 24
    iput-object p12, p0, Lib0;->s:Landroid/widget/Spinner;

    .line 25
    .line 26
    iput-object p13, p0, Lib0;->t:Landroid/widget/Button;

    .line 27
    .line 28
    iput-object p14, p0, Lib0;->u:Landroid/widget/TextView;

    .line 29
    .line 30
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    .line 1
    iget-object v12, p0, Lib0;->t:Landroid/widget/Button;

    .line 2
    .line 3
    iget-object v13, p0, Lib0;->u:Landroid/widget/TextView;

    .line 4
    .line 5
    iget-object v0, p0, Lib0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-object v1, p0, Lib0;->j:Landroid/app/AlertDialog;

    .line 8
    .line 9
    iget-wide v2, p0, Lib0;->k:J

    .line 10
    .line 11
    iget-object v4, p0, Lib0;->l:Ljava/lang/String;

    .line 12
    .line 13
    iget-object v5, p0, Lib0;->m:Ljava/util/Set;

    .line 14
    .line 15
    iget-object v6, p0, Lib0;->n:[Z

    .line 16
    .line 17
    iget-object v7, p0, Lib0;->o:Ljava/lang/String;

    .line 18
    .line 19
    iget-object v8, p0, Lib0;->p:Ljava/util/ArrayList;

    .line 20
    .line 21
    iget-object v9, p0, Lib0;->q:Ljava/util/ArrayList;

    .line 22
    .line 23
    iget-object v10, p0, Lib0;->r:Landroid/widget/ArrayAdapter;

    .line 24
    .line 25
    iget-object v11, p0, Lib0;->s:Landroid/widget/Spinner;

    .line 26
    .line 27
    invoke-static/range {v0 .. v13}, Lcom/local/deepseekshell/MainActivity;->i0(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method
