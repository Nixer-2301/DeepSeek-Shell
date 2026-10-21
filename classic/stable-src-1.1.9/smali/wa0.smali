.class public final synthetic Lwa0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p3, p0, Lwa0;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lwa0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 4
    .line 5
    iput-object p2, p0, Lwa0;->k:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget v0, p0, Lwa0;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lwa0;->k:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object p0, p0, Lwa0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast v1, Ljava/lang/Runnable;

    .line 11
    .line 12
    invoke-static {p0, v1, p1}, Lcom/local/deepseekshell/MainActivity;->X(Lcom/local/deepseekshell/MainActivity;Ljava/lang/Runnable;Landroid/view/View;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_0
    check-cast v1, Lorg/json/JSONObject;

    .line 17
    .line 18
    invoke-static {p0, v1, p1}, Lcom/local/deepseekshell/MainActivity;->P(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Landroid/view/View;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    nop

    .line 23
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
