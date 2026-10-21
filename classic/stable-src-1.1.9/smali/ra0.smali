.class public final synthetic Lra0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:J

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Landroid/widget/Spinner;

.field public final synthetic m:Ljava/util/ArrayList;

.field public final synthetic n:Ljava/util/ArrayList;

.field public final synthetic o:Landroid/widget/Spinner;

.field public final synthetic p:Landroid/widget/Switch;

.field public final synthetic q:Landroid/widget/RadioButton;

.field public final synthetic r:Lorg/json/JSONObject;

.field public final synthetic s:[Z

.field public final synthetic t:Ljava/util/HashSet;

.field public final synthetic u:Ljava/util/ArrayList;

.field public final synthetic v:Landroid/widget/Switch;

.field public final synthetic w:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/widget/Spinner;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/Spinner;Landroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;[ZLjava/util/HashSet;Ljava/util/ArrayList;Landroid/widget/Switch;Landroid/app/AlertDialog;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lra0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-wide p2, p0, Lra0;->j:J

    .line 7
    .line 8
    iput-object p4, p0, Lra0;->k:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p5, p0, Lra0;->l:Landroid/widget/Spinner;

    .line 11
    .line 12
    iput-object p6, p0, Lra0;->m:Ljava/util/ArrayList;

    .line 13
    .line 14
    iput-object p7, p0, Lra0;->n:Ljava/util/ArrayList;

    .line 15
    .line 16
    iput-object p8, p0, Lra0;->o:Landroid/widget/Spinner;

    .line 17
    .line 18
    iput-object p9, p0, Lra0;->p:Landroid/widget/Switch;

    .line 19
    .line 20
    iput-object p10, p0, Lra0;->q:Landroid/widget/RadioButton;

    .line 21
    .line 22
    iput-object p11, p0, Lra0;->r:Lorg/json/JSONObject;

    .line 23
    .line 24
    iput-object p12, p0, Lra0;->s:[Z

    .line 25
    .line 26
    iput-object p13, p0, Lra0;->t:Ljava/util/HashSet;

    .line 27
    .line 28
    iput-object p14, p0, Lra0;->u:Ljava/util/ArrayList;

    .line 29
    .line 30
    iput-object p15, p0, Lra0;->v:Landroid/widget/Switch;

    .line 31
    .line 32
    move-object/from16 p1, p16

    .line 33
    .line 34
    iput-object p1, p0, Lra0;->w:Landroid/app/AlertDialog;

    .line 35
    .line 36
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v14, v0, Lra0;->v:Landroid/widget/Switch;

    .line 4
    .line 5
    iget-object v15, v0, Lra0;->w:Landroid/app/AlertDialog;

    .line 6
    .line 7
    iget-object v1, v0, Lra0;->c:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    move-object v3, v1

    .line 10
    iget-wide v1, v0, Lra0;->j:J

    .line 11
    .line 12
    move-object v4, v3

    .line 13
    iget-object v3, v0, Lra0;->k:Ljava/lang/String;

    .line 14
    .line 15
    move-object v5, v4

    .line 16
    iget-object v4, v0, Lra0;->l:Landroid/widget/Spinner;

    .line 17
    .line 18
    move-object v6, v5

    .line 19
    iget-object v5, v0, Lra0;->m:Ljava/util/ArrayList;

    .line 20
    .line 21
    move-object v7, v6

    .line 22
    iget-object v6, v0, Lra0;->n:Ljava/util/ArrayList;

    .line 23
    .line 24
    move-object v8, v7

    .line 25
    iget-object v7, v0, Lra0;->o:Landroid/widget/Spinner;

    .line 26
    .line 27
    move-object v9, v8

    .line 28
    iget-object v8, v0, Lra0;->p:Landroid/widget/Switch;

    .line 29
    .line 30
    move-object v10, v9

    .line 31
    iget-object v9, v0, Lra0;->q:Landroid/widget/RadioButton;

    .line 32
    .line 33
    move-object v11, v10

    .line 34
    iget-object v10, v0, Lra0;->r:Lorg/json/JSONObject;

    .line 35
    .line 36
    move-object v12, v11

    .line 37
    iget-object v11, v0, Lra0;->s:[Z

    .line 38
    .line 39
    move-object v13, v12

    .line 40
    iget-object v12, v0, Lra0;->t:Ljava/util/HashSet;

    .line 41
    .line 42
    iget-object v0, v0, Lra0;->u:Ljava/util/ArrayList;

    .line 43
    .line 44
    move-object/from16 v16, v13

    .line 45
    .line 46
    move-object v13, v0

    .line 47
    move-object/from16 v0, v16

    .line 48
    .line 49
    move-object/from16 v16, p1

    .line 50
    .line 51
    invoke-static/range {v0 .. v16}, Lcom/local/deepseekshell/MainActivity;->w(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Landroid/widget/Spinner;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/Spinner;Landroid/widget/Switch;Landroid/widget/RadioButton;Lorg/json/JSONObject;[ZLjava/util/HashSet;Ljava/util/ArrayList;Landroid/widget/Switch;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 52
    .line 53
    .line 54
    return-void
.end method
