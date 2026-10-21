.class public final synthetic Ljb0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:J

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Landroid/widget/SeekBar;

.field public final synthetic m:Landroid/widget/SeekBar;

.field public final synthetic n:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/app/AlertDialog;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ljb0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-wide p2, p0, Ljb0;->j:J

    .line 7
    .line 8
    iput-object p4, p0, Ljb0;->k:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p5, p0, Ljb0;->l:Landroid/widget/SeekBar;

    .line 11
    .line 12
    iput-object p6, p0, Ljb0;->m:Landroid/widget/SeekBar;

    .line 13
    .line 14
    iput-object p7, p0, Ljb0;->n:Landroid/app/AlertDialog;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    .line 1
    iget-object v5, p0, Ljb0;->m:Landroid/widget/SeekBar;

    .line 2
    .line 3
    iget-object v6, p0, Ljb0;->n:Landroid/app/AlertDialog;

    .line 4
    .line 5
    iget-object v0, p0, Ljb0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-wide v1, p0, Ljb0;->j:J

    .line 8
    .line 9
    iget-object v3, p0, Ljb0;->k:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v4, p0, Ljb0;->l:Landroid/widget/SeekBar;

    .line 12
    .line 13
    move-object v7, p1

    .line 14
    invoke-static/range {v0 .. v7}, Lcom/local/deepseekshell/MainActivity;->x0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
