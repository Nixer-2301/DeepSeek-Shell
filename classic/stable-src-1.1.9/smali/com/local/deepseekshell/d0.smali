.class public final synthetic Lcom/local/deepseekshell/d0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/e0;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/e0;I)V
    .locals 0

    .line 1
    iput p2, p0, Lcom/local/deepseekshell/d0;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lcom/local/deepseekshell/d0;->j:Lcom/local/deepseekshell/e0;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 1
    iget v0, p0, Lcom/local/deepseekshell/d0;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/local/deepseekshell/d0;->j:Lcom/local/deepseekshell/e0;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->f(Lcom/local/deepseekshell/e0;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :pswitch_0
    invoke-static {p0}, Lcom/local/deepseekshell/e0;->e(Lcom/local/deepseekshell/e0;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    nop

    .line 17
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
