.class public final synthetic Lqa0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Lorg/json/JSONObject;

.field public final synthetic k:Ljava/util/ArrayList;

.field public final synthetic l:Ljava/util/ArrayList;

.field public final synthetic m:Landroid/widget/ArrayAdapter;

.field public final synthetic n:Landroid/widget/Spinner;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lqa0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lqa0;->j:Lorg/json/JSONObject;

    .line 7
    .line 8
    iput-object p3, p0, Lqa0;->k:Ljava/util/ArrayList;

    .line 9
    .line 10
    iput-object p4, p0, Lqa0;->l:Ljava/util/ArrayList;

    .line 11
    .line 12
    iput-object p5, p0, Lqa0;->m:Landroid/widget/ArrayAdapter;

    .line 13
    .line 14
    iput-object p6, p0, Lqa0;->n:Landroid/widget/Spinner;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget-object v4, p0, Lqa0;->m:Landroid/widget/ArrayAdapter;

    .line 2
    .line 3
    iget-object v5, p0, Lqa0;->n:Landroid/widget/Spinner;

    .line 4
    .line 5
    iget-object v0, p0, Lqa0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-object v1, p0, Lqa0;->j:Lorg/json/JSONObject;

    .line 8
    .line 9
    iget-object v2, p0, Lqa0;->k:Ljava/util/ArrayList;

    .line 10
    .line 11
    iget-object v3, p0, Lqa0;->l:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-static/range {v0 .. v5}, Lcom/local/deepseekshell/MainActivity;->p(Lcom/local/deepseekshell/MainActivity;Lorg/json/JSONObject;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
