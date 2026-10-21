.class public final synthetic Ly90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:J

.field public final synthetic l:Landroid/app/AlertDialog;

.field public final synthetic m:Ljava/lang/Boolean;

.field public final synthetic n:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/Boolean;Landroid/app/AlertDialog;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Ly90;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Ly90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    iput-wide p2, p0, Ly90;->k:J

    .line 10
    .line 11
    iput-object p4, p0, Ly90;->n:Ljava/io/Serializable;

    .line 12
    .line 13
    iput-object p5, p0, Ly90;->m:Ljava/lang/Boolean;

    .line 14
    .line 15
    iput-object p6, p0, Ly90;->l:Landroid/app/AlertDialog;

    .line 16
    .line 17
    return-void
.end method

.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Boolean;)V
    .locals 1

    .line 18
    const/4 v0, 0x1

    iput v0, p0, Ly90;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly90;->j:Lcom/local/deepseekshell/MainActivity;

    iput-wide p2, p0, Ly90;->k:J

    iput-object p4, p0, Ly90;->n:Ljava/io/Serializable;

    iput-object p5, p0, Ly90;->l:Landroid/app/AlertDialog;

    iput-object p6, p0, Ly90;->m:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    .line 1
    iget v0, p0, Ly90;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Ly90;->n:Ljava/io/Serializable;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    move-object v5, v1

    .line 9
    check-cast v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 10
    .line 11
    iget-object v6, p0, Ly90;->l:Landroid/app/AlertDialog;

    .line 12
    .line 13
    iget-object v7, p0, Ly90;->m:Ljava/lang/Boolean;

    .line 14
    .line 15
    iget-object v2, p0, Ly90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 16
    .line 17
    iget-wide v3, p0, Ly90;->k:J

    .line 18
    .line 19
    invoke-static/range {v2 .. v7}, Lcom/local/deepseekshell/MainActivity;->a(Lcom/local/deepseekshell/MainActivity;JLjava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Boolean;)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :pswitch_0
    move-object v11, v1

    .line 24
    check-cast v11, Ljava/lang/String;

    .line 25
    .line 26
    iget-object v12, p0, Ly90;->m:Ljava/lang/Boolean;

    .line 27
    .line 28
    iget-object v13, p0, Ly90;->l:Landroid/app/AlertDialog;

    .line 29
    .line 30
    iget-object v8, p0, Ly90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 31
    .line 32
    iget-wide v9, p0, Ly90;->k:J

    .line 33
    .line 34
    invoke-static/range {v8 .. v13}, Lcom/local/deepseekshell/MainActivity;->Q0(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Ljava/lang/Boolean;Landroid/app/AlertDialog;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    nop

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
