.class public final synthetic Lk90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Landroid/app/AlertDialog;

.field public final synthetic k:J


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lk90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lk90;->j:Landroid/app/AlertDialog;

    .line 7
    .line 8
    iput-wide p3, p0, Lk90;->k:J

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lk90;->j:Landroid/app/AlertDialog;

    .line 2
    .line 3
    iget-wide v1, p0, Lk90;->k:J

    .line 4
    .line 5
    iget-object p0, p0, Lk90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    invoke-static {p0, v0, v1, v2, p1}, Lcom/local/deepseekshell/MainActivity;->r0(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLandroid/content/DialogInterface;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
