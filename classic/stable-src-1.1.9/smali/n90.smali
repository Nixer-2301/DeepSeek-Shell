.class public final synthetic Ln90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:J

.field public final synthetic l:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Exception;I)V
    .locals 0

    .line 1
    iput p5, p0, Ln90;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Ln90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 4
    .line 5
    iput-wide p2, p0, Ln90;->k:J

    .line 6
    .line 7
    iput-object p4, p0, Ln90;->l:Ljava/lang/Exception;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Ln90;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Ln90;->l:Ljava/lang/Exception;

    .line 4
    .line 5
    iget-wide v2, p0, Ln90;->k:J

    .line 6
    .line 7
    iget-object p0, p0, Ln90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    invoke-static {p0, v2, v3, v1}, Lcom/local/deepseekshell/MainActivity;->Z(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Exception;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_0
    invoke-static {p0, v2, v3, v1}, Lcom/local/deepseekshell/MainActivity;->t(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Exception;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
