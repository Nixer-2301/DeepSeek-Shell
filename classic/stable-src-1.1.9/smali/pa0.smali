.class public final synthetic Lpa0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic k:Lorg/json/JSONObject;

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    iput v0, p0, Lpa0;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lpa0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    iput-object p2, p0, Lpa0;->l:Ljava/lang/String;

    .line 10
    .line 11
    iput-object p3, p0, Lpa0;->k:Lorg/json/JSONObject;

    .line 12
    .line 13
    iput-object p4, p0, Lpa0;->m:Ljava/lang/Object;

    .line 14
    .line 15
    return-void
.end method

.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;I)V
    .locals 0

    .line 16
    iput p5, p0, Lpa0;->c:I

    iput-object p1, p0, Lpa0;->j:Lcom/local/deepseekshell/MainActivity;

    iput-object p2, p0, Lpa0;->k:Lorg/json/JSONObject;

    iput-object p3, p0, Lpa0;->l:Ljava/lang/String;

    iput-object p4, p0, Lpa0;->m:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 12

    .line 1
    iget v0, p0, Lpa0;->c:I

    .line 2
    .line 3
    iget-object v1, p0, Lpa0;->m:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object v4, p0, Lpa0;->k:Lorg/json/JSONObject;

    .line 9
    .line 10
    move-object v5, v1

    .line 11
    check-cast v5, Ljava/lang/String;

    .line 12
    .line 13
    iget-object v2, p0, Lpa0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 14
    .line 15
    iget-object v3, p0, Lpa0;->l:Ljava/lang/String;

    .line 16
    .line 17
    move-object v6, p1

    .line 18
    move v7, p2

    .line 19
    invoke-static/range {v2 .. v7}, Lcom/local/deepseekshell/MainActivity;->i(Lcom/local/deepseekshell/MainActivity;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :pswitch_0
    move-object v10, p1

    .line 24
    move v11, p2

    .line 25
    iget-object v8, p0, Lpa0;->l:Ljava/lang/String;

    .line 26
    .line 27
    move-object v9, v1

    .line 28
    check-cast v9, Ljava/lang/Runnable;

    .line 29
    .line 30
    iget-object v6, p0, Lpa0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 31
    .line 32
    iget-object v7, p0, Lpa0;->k:Lorg/json/JSONObject;

    .line 33
    .line 34
    invoke-static/range {v6 .. v11}, Lcom/local/deepseekshell/MainActivity;->u0(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_1
    move-object v10, p1

    .line 39
    move v11, p2

    .line 40
    iget-object v8, p0, Lpa0;->l:Ljava/lang/String;

    .line 41
    .line 42
    move-object v9, v1

    .line 43
    check-cast v9, Ljava/lang/Runnable;

    .line 44
    .line 45
    iget-object v6, p0, Lpa0;->j:Lcom/local/deepseekshell/MainActivity;

    .line 46
    .line 47
    iget-object v7, p0, Lpa0;->k:Lorg/json/JSONObject;

    .line 48
    .line 49
    invoke-static/range {v6 .. v11}, Lcom/local/deepseekshell/MainActivity;->k(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
