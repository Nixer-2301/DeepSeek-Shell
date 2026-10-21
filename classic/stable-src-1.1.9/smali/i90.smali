.class public final synthetic Li90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:J

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;I)V
    .locals 0

    .line 1
    iput p6, p0, Li90;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Li90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 4
    .line 5
    iput-wide p2, p0, Li90;->k:J

    .line 6
    .line 7
    iput-object p4, p0, Li90;->l:Ljava/lang/String;

    .line 8
    .line 9
    iput-object p5, p0, Li90;->m:Landroid/app/AlertDialog;

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 12

    .line 1
    iget v0, p0, Li90;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v4, p0, Li90;->l:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v5, p0, Li90;->m:Landroid/app/AlertDialog;

    .line 9
    .line 10
    iget-object v1, p0, Li90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 11
    .line 12
    iget-wide v2, p0, Li90;->k:J

    .line 13
    .line 14
    move-object v6, p1

    .line 15
    invoke-static/range {v1 .. v6}, Lcom/local/deepseekshell/MainActivity;->A(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :pswitch_0
    move-object v11, p1

    .line 20
    iget-object v9, p0, Li90;->l:Ljava/lang/String;

    .line 21
    .line 22
    iget-object v10, p0, Li90;->m:Landroid/app/AlertDialog;

    .line 23
    .line 24
    iget-object v6, p0, Li90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 25
    .line 26
    iget-wide v7, p0, Li90;->k:J

    .line 27
    .line 28
    invoke-static/range {v6 .. v11}, Lcom/local/deepseekshell/MainActivity;->D0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_1
    move-object v11, p1

    .line 33
    iget-object v9, p0, Li90;->l:Ljava/lang/String;

    .line 34
    .line 35
    iget-object v10, p0, Li90;->m:Landroid/app/AlertDialog;

    .line 36
    .line 37
    iget-object v6, p0, Li90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 38
    .line 39
    iget-wide v7, p0, Li90;->k:J

    .line 40
    .line 41
    invoke-static/range {v6 .. v11}, Lcom/local/deepseekshell/MainActivity;->F0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :pswitch_2
    move-object v11, p1

    .line 46
    iget-object v9, p0, Li90;->l:Ljava/lang/String;

    .line 47
    .line 48
    iget-object v10, p0, Li90;->m:Landroid/app/AlertDialog;

    .line 49
    .line 50
    iget-object v6, p0, Li90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 51
    .line 52
    iget-wide v7, p0, Li90;->k:J

    .line 53
    .line 54
    invoke-static/range {v6 .. v11}, Lcom/local/deepseekshell/MainActivity;->c1(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    nop

    .line 59
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
