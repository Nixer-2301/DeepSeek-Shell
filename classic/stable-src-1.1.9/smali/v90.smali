.class public final synthetic Lv90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:J

.field public final synthetic l:Landroid/app/AlertDialog;

.field public final synthetic m:Ljava/lang/Object;

.field public final synthetic n:Ljava/lang/Object;

.field public final synthetic o:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(JLandroid/app/AlertDialog;Lcom/local/deepseekshell/MainActivity;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lv90;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p4, p0, Lv90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    iput-wide p1, p0, Lv90;->k:J

    .line 10
    .line 11
    iput-object p6, p0, Lv90;->m:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object p5, p0, Lv90;->n:Ljava/lang/Object;

    .line 14
    .line 15
    iput-object p3, p0, Lv90;->l:Landroid/app/AlertDialog;

    .line 16
    .line 17
    iput-object p7, p0, Lv90;->o:Ljava/lang/Object;

    .line 18
    .line 19
    return-void
.end method

.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLandroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 1

    .line 20
    const/4 v0, 0x0

    iput v0, p0, Lv90;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv90;->j:Lcom/local/deepseekshell/MainActivity;

    iput-object p2, p0, Lv90;->l:Landroid/app/AlertDialog;

    iput-wide p3, p0, Lv90;->k:J

    iput-object p5, p0, Lv90;->m:Ljava/lang/Object;

    iput-object p6, p0, Lv90;->n:Ljava/lang/Object;

    iput-object p7, p0, Lv90;->o:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lv90;->c:I

    .line 4
    .line 5
    iget-object v2, v0, Lv90;->o:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object v3, v0, Lv90;->n:Ljava/lang/Object;

    .line 8
    .line 9
    iget-object v4, v0, Lv90;->m:Ljava/lang/Object;

    .line 10
    .line 11
    packed-switch v1, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    move-object v10, v4

    .line 15
    check-cast v10, Ljava/lang/String;

    .line 16
    .line 17
    move-object v9, v3

    .line 18
    check-cast v9, Ljava/lang/Boolean;

    .line 19
    .line 20
    iget-object v7, v0, Lv90;->l:Landroid/app/AlertDialog;

    .line 21
    .line 22
    move-object v11, v2

    .line 23
    check-cast v11, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 24
    .line 25
    iget-wide v5, v0, Lv90;->k:J

    .line 26
    .line 27
    iget-object v8, v0, Lv90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 28
    .line 29
    invoke-static/range {v5 .. v11}, Lcom/local/deepseekshell/MainActivity;->a1(JLandroid/app/AlertDialog;Lcom/local/deepseekshell/MainActivity;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :pswitch_0
    move-object/from16 v16, v4

    .line 34
    .line 35
    check-cast v16, Landroid/widget/Spinner;

    .line 36
    .line 37
    move-object/from16 v17, v3

    .line 38
    .line 39
    check-cast v17, Landroid/widget/Button;

    .line 40
    .line 41
    move-object/from16 v18, v2

    .line 42
    .line 43
    check-cast v18, Landroid/widget/TextView;

    .line 44
    .line 45
    iget-object v12, v0, Lv90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 46
    .line 47
    iget-object v13, v0, Lv90;->l:Landroid/app/AlertDialog;

    .line 48
    .line 49
    iget-wide v14, v0, Lv90;->k:J

    .line 50
    .line 51
    invoke-static/range {v12 .. v18}, Lcom/local/deepseekshell/MainActivity;->U0(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLandroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;)V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
