.class Lcom/local/deepseekshell/MainActivity$a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/MainActivity;->w1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/local/deepseekshell/MainActivity;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity$a;->a:Lcom/local/deepseekshell/MainActivity;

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
    if-eqz p3, :cond_0

    .line 2
    .line 3
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity$a;->a:Lcom/local/deepseekshell/MainActivity;

    .line 4
    .line 5
    add-int/lit8 p2, p2, 0xf

    .line 6
    .line 7
    invoke-virtual {p0, p2}, Lcom/local/deepseekshell/MainActivity;->D4(I)V

    .line 8
    .line 9
    .line 10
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
