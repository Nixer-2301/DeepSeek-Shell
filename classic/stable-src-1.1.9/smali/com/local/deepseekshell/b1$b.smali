.class final Lcom/local/deepseekshell/b1$b;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/b1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field final a:Lcom/local/deepseekshell/MainActivity;

.field b:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field c:Ljava/lang/String;

.field d:Ljava/lang/String;

.field e:Landroid/view/View;

.field f:Ljava/lang/String;

.field g:Ljava/lang/String;

.field h:Landroid/content/DialogInterface$OnClickListener;

.field i:Landroid/content/DialogInterface$OnClickListener;

.field j:Landroid/content/DialogInterface$OnClickListener;

.field k:[Ljava/lang/String;

.field l:I


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;Ljava/util/function/Supplier;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/local/deepseekshell/MainActivity;",
            "Ljava/util/function/Supplier<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/local/deepseekshell/b1$b;->c:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v0, -0x1

    .line 9
    iput v0, p0, Lcom/local/deepseekshell/b1$b;->l:I

    .line 10
    .line 11
    iput-object p1, p0, Lcom/local/deepseekshell/b1$b;->a:Lcom/local/deepseekshell/MainActivity;

    .line 12
    .line 13
    iput-object p2, p0, Lcom/local/deepseekshell/b1$b;->b:Ljava/util/function/Supplier;

    .line 14
    .line 15
    return-void
.end method

.method public static synthetic a(Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/local/deepseekshell/b1$b;->d(Landroid/view/View;)Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static synthetic d(Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 1
    return-object p0
.end method


# virtual methods
.method public b(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;
    .locals 2

    .line 1
    new-instance v0, Lcom/local/deepseekshell/k;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p1, v1}, Lcom/local/deepseekshell/k;-><init>(Ljava/lang/Object;I)V

    .line 5
    .line 6
    .line 7
    iput-object v0, p0, Lcom/local/deepseekshell/b1$b;->b:Ljava/util/function/Supplier;

    .line 8
    .line 9
    return-object p0
.end method

.method public c()Lcom/local/deepseekshell/b1;
    .locals 2

    .line 1
    new-instance v0, Lcom/local/deepseekshell/b1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, v1}, Lcom/local/deepseekshell/b1;-><init>(Lcom/local/deepseekshell/b1$b;I)V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lcom/local/deepseekshell/b1$b;->a:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Lcom/local/deepseekshell/MainActivity;->K4(Landroid/app/AlertDialog;)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public e(I)Lcom/local/deepseekshell/b1$b;
    .locals 0

    .line 1
    iput p1, p0, Lcom/local/deepseekshell/b1$b;->l:I

    .line 2
    .line 3
    return-object p0
.end method

.method public f([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/b1$b;->k:[Ljava/lang/String;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/local/deepseekshell/b1$b;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 4
    .line 5
    return-object p0
.end method

.method public g(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/b1$b;->d:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public h(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/b1$b;->g:Ljava/lang/String;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/local/deepseekshell/b1$b;->i:Landroid/content/DialogInterface$OnClickListener;

    .line 4
    .line 5
    return-object p0
.end method

.method public i(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/local/deepseekshell/b1$b;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/b1$b;->f:Ljava/lang/String;

    .line 2
    .line 3
    iput-object p2, p0, Lcom/local/deepseekshell/b1$b;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 4
    .line 5
    return-object p0
.end method

.method public j(Ljava/lang/String;)Lcom/local/deepseekshell/b1$b;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/b1$b;->c:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public k(Landroid/view/View;)Lcom/local/deepseekshell/b1$b;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/b1$b;->e:Landroid/view/View;

    .line 2
    .line 3
    return-object p0
.end method

.method public l()Lcom/local/deepseekshell/b1;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/b1$b;->c()Lcom/local/deepseekshell/b1;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0}, Lcom/local/deepseekshell/ShellTheme;->show(Landroid/app/Dialog;)V

    .line 6
    .line 7
    .line 8
    return-object p0
.end method
