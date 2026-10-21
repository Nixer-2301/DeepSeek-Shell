.class public final synthetic Lo90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Lorg/json/JSONObject;

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Landroid/widget/EditText;

.field public final synthetic m:Landroid/widget/EditText;

.field public final synthetic n:Ljava/lang/Runnable;

.field public final synthetic o:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lo90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lo90;->j:Lorg/json/JSONObject;

    .line 7
    .line 8
    iput-object p3, p0, Lo90;->k:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lo90;->l:Landroid/widget/EditText;

    .line 11
    .line 12
    iput-object p5, p0, Lo90;->m:Landroid/widget/EditText;

    .line 13
    .line 14
    iput-object p6, p0, Lo90;->n:Ljava/lang/Runnable;

    .line 15
    .line 16
    iput-object p7, p0, Lo90;->o:Landroid/app/AlertDialog;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    .line 1
    iget-object v5, p0, Lo90;->n:Ljava/lang/Runnable;

    .line 2
    .line 3
    iget-object v6, p0, Lo90;->o:Landroid/app/AlertDialog;

    .line 4
    .line 5
    iget-object v0, p0, Lo90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-object v1, p0, Lo90;->j:Lorg/json/JSONObject;

    .line 8
    .line 9
    iget-object v2, p0, Lo90;->k:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v3, p0, Lo90;->l:Landroid/widget/EditText;

    .line 12
    .line 13
    iget-object v4, p0, Lo90;->m:Landroid/widget/EditText;

    .line 14
    .line 15
    move-object v7, p1

    .line 16
    invoke-static/range {v0 .. v7}, Lcom/local/deepseekshell/MainActivity;->d0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
