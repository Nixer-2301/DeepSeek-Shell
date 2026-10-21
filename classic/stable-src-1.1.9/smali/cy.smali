.class public final synthetic Lcy;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:Llw;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Llw;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcy;->a:Landroid/content/Context;

    .line 5
    .line 6
    iput-object p2, p0, Lcy;->b:Llw;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcy;->b:Llw;

    .line 2
    .line 3
    check-cast p1, Ldc0;

    .line 4
    .line 5
    iget-object p0, p0, Lcy;->a:Landroid/content/Context;

    .line 6
    .line 7
    invoke-virtual {p1, p0, v0}, Ldc0;->g(Landroid/content/Context;Llw;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method
