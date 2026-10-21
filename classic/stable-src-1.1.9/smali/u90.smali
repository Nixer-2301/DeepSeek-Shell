.class public final synthetic Lu90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic j:Landroid/app/AlertDialog;

.field public final synthetic k:J

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Ljava/util/Set;

.field public final synthetic n:Ljava/util/ArrayList;

.field public final synthetic o:[Z

.field public final synthetic p:Ljava/lang/String;

.field public final synthetic q:Ljava/util/ArrayList;

.field public final synthetic r:Ljava/util/ArrayList;

.field public final synthetic s:Ljava/util/ArrayList;

.field public final synthetic t:Landroid/widget/ArrayAdapter;

.field public final synthetic u:Landroid/widget/Spinner;

.field public final synthetic v:Landroid/widget/Button;

.field public final synthetic w:Landroid/widget/TextView;

.field public final synthetic x:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;Ljava/util/ArrayList;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;Lorg/json/JSONArray;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lu90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lu90;->j:Landroid/app/AlertDialog;

    .line 7
    .line 8
    iput-wide p3, p0, Lu90;->k:J

    .line 9
    .line 10
    iput-object p5, p0, Lu90;->l:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p6, p0, Lu90;->m:Ljava/util/Set;

    .line 13
    .line 14
    iput-object p7, p0, Lu90;->n:Ljava/util/ArrayList;

    .line 15
    .line 16
    iput-object p8, p0, Lu90;->o:[Z

    .line 17
    .line 18
    iput-object p9, p0, Lu90;->p:Ljava/lang/String;

    .line 19
    .line 20
    iput-object p10, p0, Lu90;->q:Ljava/util/ArrayList;

    .line 21
    .line 22
    iput-object p11, p0, Lu90;->r:Ljava/util/ArrayList;

    .line 23
    .line 24
    iput-object p12, p0, Lu90;->s:Ljava/util/ArrayList;

    .line 25
    .line 26
    iput-object p13, p0, Lu90;->t:Landroid/widget/ArrayAdapter;

    .line 27
    .line 28
    iput-object p14, p0, Lu90;->u:Landroid/widget/Spinner;

    .line 29
    .line 30
    iput-object p15, p0, Lu90;->v:Landroid/widget/Button;

    .line 31
    .line 32
    move-object/from16 p1, p16

    .line 33
    .line 34
    iput-object p1, p0, Lu90;->w:Landroid/widget/TextView;

    .line 35
    .line 36
    move-object/from16 p1, p17

    .line 37
    .line 38
    iput-object p1, p0, Lu90;->x:Lorg/json/JSONArray;

    .line 39
    .line 40
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v15, v0, Lu90;->w:Landroid/widget/TextView;

    .line 4
    .line 5
    iget-object v1, v0, Lu90;->x:Lorg/json/JSONArray;

    .line 6
    .line 7
    iget-object v2, v0, Lu90;->c:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    move-object/from16 v16, v1

    .line 10
    .line 11
    iget-object v1, v0, Lu90;->j:Landroid/app/AlertDialog;

    .line 12
    .line 13
    move-object v4, v2

    .line 14
    iget-wide v2, v0, Lu90;->k:J

    .line 15
    .line 16
    move-object v5, v4

    .line 17
    iget-object v4, v0, Lu90;->l:Ljava/lang/String;

    .line 18
    .line 19
    move-object v6, v5

    .line 20
    iget-object v5, v0, Lu90;->m:Ljava/util/Set;

    .line 21
    .line 22
    move-object v7, v6

    .line 23
    iget-object v6, v0, Lu90;->n:Ljava/util/ArrayList;

    .line 24
    .line 25
    move-object v8, v7

    .line 26
    iget-object v7, v0, Lu90;->o:[Z

    .line 27
    .line 28
    move-object v9, v8

    .line 29
    iget-object v8, v0, Lu90;->p:Ljava/lang/String;

    .line 30
    .line 31
    move-object v10, v9

    .line 32
    iget-object v9, v0, Lu90;->q:Ljava/util/ArrayList;

    .line 33
    .line 34
    move-object v11, v10

    .line 35
    iget-object v10, v0, Lu90;->r:Ljava/util/ArrayList;

    .line 36
    .line 37
    move-object v12, v11

    .line 38
    iget-object v11, v0, Lu90;->s:Ljava/util/ArrayList;

    .line 39
    .line 40
    move-object v13, v12

    .line 41
    iget-object v12, v0, Lu90;->t:Landroid/widget/ArrayAdapter;

    .line 42
    .line 43
    move-object v14, v13

    .line 44
    iget-object v13, v0, Lu90;->u:Landroid/widget/Spinner;

    .line 45
    .line 46
    iget-object v0, v0, Lu90;->v:Landroid/widget/Button;

    .line 47
    .line 48
    move-object/from16 v17, v14

    .line 49
    .line 50
    move-object v14, v0

    .line 51
    move-object/from16 v0, v17

    .line 52
    .line 53
    invoke-static/range {v0 .. v16}, Lcom/local/deepseekshell/MainActivity;->B(Lcom/local/deepseekshell/MainActivity;Landroid/app/AlertDialog;JLjava/lang/String;Ljava/util/Set;Ljava/util/ArrayList;[ZLjava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ArrayAdapter;Landroid/widget/Spinner;Landroid/widget/Button;Landroid/widget/TextView;Lorg/json/JSONArray;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method
