.class Lcom/local/deepseekshell/o$a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/o;->L()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic c:Lcom/local/deepseekshell/o;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/o;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/o$a;->c:Lcom/local/deepseekshell/o;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/local/deepseekshell/o$a;->c:Lcom/local/deepseekshell/o;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/local/deepseekshell/o;->o(Lcom/local/deepseekshell/o;)Landroid/widget/Spinner;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    const/4 p2, 0x1

    .line 12
    if-ne p1, p2, :cond_0

    .line 13
    .line 14
    const-string p1, "dark"

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const-string p1, "light"

    .line 18
    .line 19
    :goto_0
    sget-object p2, Lcom/local/deepseekshell/j;->a:[Ljava/lang/String;

    .line 20
    .line 21
    iget-object p3, p0, Lcom/local/deepseekshell/o$a;->c:Lcom/local/deepseekshell/o;

    .line 22
    .line 23
    invoke-static {p3}, Lcom/local/deepseekshell/o;->m(Lcom/local/deepseekshell/o;)Landroid/widget/Spinner;

    .line 24
    .line 25
    .line 26
    move-result-object p3

    .line 27
    invoke-virtual {p3}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    .line 28
    .line 29
    .line 30
    move-result p3

    .line 31
    aget-object p2, p2, p3

    .line 32
    .line 33
    iget-object p3, p0, Lcom/local/deepseekshell/o$a;->c:Lcom/local/deepseekshell/o;

    .line 34
    .line 35
    invoke-static {p3}, Lcom/local/deepseekshell/o;->n(Lcom/local/deepseekshell/o;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p3

    .line 39
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result p3

    .line 43
    if-eqz p3, :cond_2

    .line 44
    .line 45
    iget-object p3, p0, Lcom/local/deepseekshell/o$a;->c:Lcom/local/deepseekshell/o;

    .line 46
    .line 47
    invoke-static {p3}, Lcom/local/deepseekshell/o;->l(Lcom/local/deepseekshell/o;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p3

    .line 51
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result p3

    .line 55
    if-nez p3, :cond_1

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_1
    return-void

    .line 59
    :cond_2
    :goto_1
    iget-object p3, p0, Lcom/local/deepseekshell/o$a;->c:Lcom/local/deepseekshell/o;

    .line 60
    .line 61
    invoke-static {p3, p1}, Lcom/local/deepseekshell/o;->q(Lcom/local/deepseekshell/o;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    iget-object p1, p0, Lcom/local/deepseekshell/o$a;->c:Lcom/local/deepseekshell/o;

    .line 65
    .line 66
    invoke-static {p1, p2}, Lcom/local/deepseekshell/o;->p(Lcom/local/deepseekshell/o;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    iget-object p0, p0, Lcom/local/deepseekshell/o$a;->c:Lcom/local/deepseekshell/o;

    .line 70
    .line 71
    invoke-static {p0}, Lcom/local/deepseekshell/o;->r(Lcom/local/deepseekshell/o;)V

    .line 72
    .line 73
    .line 74
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 1
    return-void
.end method
