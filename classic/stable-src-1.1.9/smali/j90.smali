.class public final synthetic Lj90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:J

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/Object;I)V
    .locals 0

    .line 1
    iput p5, p0, Lj90;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lj90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 4
    .line 5
    iput-wide p2, p0, Lj90;->k:J

    .line 6
    .line 7
    iput-object p4, p0, Lj90;->l:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 1
    iget v0, p0, Lj90;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lj90;->l:Ljava/lang/Object;

    .line 4
    .line 5
    iget-wide v2, p0, Lj90;->k:J

    .line 6
    .line 7
    iget-object p0, p0, Lj90;->j:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    check-cast v1, Ljava/lang/String;

    .line 13
    .line 14
    invoke-static {p0, v2, v3, v1, p1}, Lcom/local/deepseekshell/MainActivity;->b1(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/view/View;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    check-cast v1, Landroid/widget/SeekBar;

    .line 19
    .line 20
    invoke-static {p0, v2, v3, v1, p1}, Lcom/local/deepseekshell/MainActivity;->I0(Lcom/local/deepseekshell/MainActivity;JLandroid/widget/SeekBar;Landroid/view/View;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    nop

    .line 25
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
