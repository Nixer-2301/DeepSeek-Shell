.class public final synthetic Lza0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Landroid/widget/EditText;

.field public final synthetic b:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lza0;->a:Landroid/widget/EditText;

    .line 5
    .line 6
    iput-object p2, p0, Lza0;->b:Landroid/widget/EditText;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Lza0;->a:Landroid/widget/EditText;

    .line 2
    .line 3
    iget-object p0, p0, Lza0;->b:Landroid/widget/EditText;

    .line 4
    .line 5
    invoke-static {v0, p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->w0(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CompoundButton;Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
