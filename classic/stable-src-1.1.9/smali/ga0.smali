.class public final synthetic Lga0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:J

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/graphics/Bitmap;I)V
    .locals 0

    .line 1
    iput p6, p0, Lga0;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lga0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 4
    .line 5
    iput-wide p2, p0, Lga0;->k:J

    .line 6
    .line 7
    iput-object p4, p0, Lga0;->l:Ljava/lang/String;

    .line 8
    .line 9
    iput-object p5, p0, Lga0;->m:Landroid/graphics/Bitmap;

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    iget v0, p0, Lga0;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lga0;->m:Landroid/graphics/Bitmap;

    .line 4
    .line 5
    iget-object v2, p0, Lga0;->l:Ljava/lang/String;

    .line 6
    .line 7
    iget-wide v3, p0, Lga0;->k:J

    .line 8
    .line 9
    iget-object p0, p0, Lga0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    invoke-static {p0, v3, v4, v2, v1}, Lcom/local/deepseekshell/MainActivity;->I(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    invoke-static {p0, v3, v4, v2, v1}, Lcom/local/deepseekshell/MainActivity;->r(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/graphics/Bitmap;)V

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
