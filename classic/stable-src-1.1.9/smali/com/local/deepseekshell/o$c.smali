.class Lcom/local/deepseekshell/o$c;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/o;->L()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/local/deepseekshell/o;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/o;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/o$c;->a:Lcom/local/deepseekshell/o;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/o$c;->a:Lcom/local/deepseekshell/o;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/local/deepseekshell/o;->k(Lcom/local/deepseekshell/o;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lcom/local/deepseekshell/o$c;->a:Lcom/local/deepseekshell/o;

    .line 10
    .line 11
    invoke-static {p0}, Lcom/local/deepseekshell/o;->s(Lcom/local/deepseekshell/o;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 1
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 1
    return-void
.end method
