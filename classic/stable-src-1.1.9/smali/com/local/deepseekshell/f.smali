.class public final synthetic Lcom/local/deepseekshell/f;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, Lcom/local/deepseekshell/f;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lcom/local/deepseekshell/f;->j:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lcom/local/deepseekshell/f;->k:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Lcom/local/deepseekshell/f;->l:Ljava/lang/Object;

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
    .locals 3

    .line 1
    iget v0, p0, Lcom/local/deepseekshell/f;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lcom/local/deepseekshell/f;->l:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/local/deepseekshell/f;->k:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/local/deepseekshell/f;->j:Ljava/lang/Object;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    check-cast p0, Lcom/local/deepseekshell/o;

    .line 13
    .line 14
    check-cast v2, Lcom/local/deepseekshell/k;

    .line 15
    .line 16
    check-cast v1, Landroid/widget/TextView;

    .line 17
    .line 18
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/o;->b(Lcom/local/deepseekshell/o;Lcom/local/deepseekshell/k;Landroid/widget/TextView;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_0
    check-cast p0, Lcom/local/deepseekshell/g;

    .line 23
    .line 24
    check-cast v2, Ljava/lang/String;

    .line 25
    .line 26
    check-cast v1, Ljava/lang/String;

    .line 27
    .line 28
    invoke-static {p0, v2, v1}, Lcom/local/deepseekshell/g;->a(Lcom/local/deepseekshell/g;Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    nop

    .line 33
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
