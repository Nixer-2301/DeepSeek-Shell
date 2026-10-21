.class public final synthetic Lsa0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Ljava/util/ArrayList;

.field public final synthetic k:Landroid/widget/Spinner;

.field public final synthetic l:Lorg/json/JSONObject;

.field public final synthetic m:Lqa0;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Ljava/util/ArrayList;Landroid/widget/Spinner;Lorg/json/JSONObject;Lqa0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lsa0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lsa0;->j:Ljava/util/ArrayList;

    .line 7
    .line 8
    iput-object p3, p0, Lsa0;->k:Landroid/widget/Spinner;

    .line 9
    .line 10
    iput-object p4, p0, Lsa0;->l:Lorg/json/JSONObject;

    .line 11
    .line 12
    iput-object p5, p0, Lsa0;->m:Lqa0;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 1
    iget-object v3, p0, Lsa0;->l:Lorg/json/JSONObject;

    .line 2
    .line 3
    iget-object v4, p0, Lsa0;->m:Lqa0;

    .line 4
    .line 5
    iget-object v0, p0, Lsa0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-object v1, p0, Lsa0;->j:Ljava/util/ArrayList;

    .line 8
    .line 9
    iget-object v2, p0, Lsa0;->k:Landroid/widget/Spinner;

    .line 10
    .line 11
    move-object v5, p1

    .line 12
    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/MainActivity;->X0(Lcom/local/deepseekshell/MainActivity;Ljava/util/ArrayList;Landroid/widget/Spinner;Lorg/json/JSONObject;Lqa0;Landroid/view/View;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method
