.class public abstract Lhi;
.super Landroid/app/Dialog;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lk70;


# instance fields
.field public c:Ln70;

.field public final j:Lae;


# direct methods
.method public constructor <init>(Landroid/view/ContextThemeWrapper;I)V
    .locals 1

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Lae;

    .line 5
    .line 6
    new-instance p2, Lx2;

    .line 7
    .line 8
    const/4 v0, 0x6

    .line 9
    invoke-direct {p2, p0, v0}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 10
    .line 11
    .line 12
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    new-instance v0, Ljava/util/ArrayDeque;

    .line 16
    .line 17
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object v0, p1, Lae;->c:Ljava/lang/Object;

    .line 21
    .line 22
    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p1, Lae;->a:Z

    .line 24
    .line 25
    iput-object p2, p1, Lae;->b:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lyd;->a()Z

    .line 28
    .line 29
    .line 30
    move-result p2

    .line 31
    if-eqz p2, :cond_0

    .line 32
    .line 33
    new-instance p2, Lfi0;

    .line 34
    .line 35
    invoke-direct {p2, p1}, Lfi0;-><init>(Lae;)V

    .line 36
    .line 37
    .line 38
    new-instance p2, Lx2;

    .line 39
    .line 40
    const/16 v0, 0x19

    .line 41
    .line 42
    invoke-direct {p2, p1, v0}, Lx2;-><init>(Ljava/lang/Object;I)V

    .line 43
    .line 44
    .line 45
    invoke-static {p2}, Lgi0;->a(Ljava/lang/Runnable;)Landroid/window/OnBackInvokedCallback;

    .line 46
    .line 47
    .line 48
    move-result-object p2

    .line 49
    iput-object p2, p1, Lae;->d:Ljava/lang/Object;

    .line 50
    .line 51
    :cond_0
    iput-object p1, p0, Lhi;->j:Lae;

    .line 52
    .line 53
    return-void
.end method

.method public static b(Lhi;)V
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final a()Ln70;
    .locals 1

    .line 1
    iget-object v0, p0, Lhi;->c:Ln70;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ln70;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Ln70;-><init>(Lk70;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lhi;->c:Ln70;

    .line 11
    .line 12
    :cond_0
    return-object v0
.end method

.method public final onBackPressed()V
    .locals 0

    .line 1
    iget-object p0, p0, Lhi;->j:Lae;

    .line 2
    .line 3
    invoke-virtual {p0}, Lae;->c()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 5
    .line 6
    const/16 v0, 0x21

    .line 7
    .line 8
    if-lt p1, v0, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/app/Dialog;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iget-object v0, p0, Lhi;->j:Lae;

    .line 15
    .line 16
    iput-object p1, v0, Lae;->e:Ljava/lang/Object;

    .line 17
    .line 18
    invoke-virtual {v0}, Lae;->d()V

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object p1, p0, Lhi;->c:Ln70;

    .line 22
    .line 23
    if-nez p1, :cond_1

    .line 24
    .line 25
    new-instance p1, Ln70;

    .line 26
    .line 27
    invoke-direct {p1, p0}, Ln70;-><init>(Lk70;)V

    .line 28
    .line 29
    .line 30
    iput-object p1, p0, Lhi;->c:Ln70;

    .line 31
    .line 32
    :cond_1
    sget-object p0, Le70;->ON_CREATE:Le70;

    .line 33
    .line 34
    invoke-virtual {p1, p0}, Ln70;->d(Le70;)V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public final onStart()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lhi;->c:Ln70;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Ln70;

    .line 9
    .line 10
    invoke-direct {v0, p0}, Ln70;-><init>(Lk70;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lhi;->c:Ln70;

    .line 14
    .line 15
    :cond_0
    sget-object p0, Le70;->ON_RESUME:Le70;

    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ln70;->d(Le70;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public onStop()V
    .locals 2

    .line 1
    iget-object v0, p0, Lhi;->c:Ln70;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ln70;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Ln70;-><init>(Lk70;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lhi;->c:Ln70;

    .line 11
    .line 12
    :cond_0
    sget-object v1, Le70;->ON_DESTROY:Le70;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ln70;->d(Le70;)V

    .line 15
    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lhi;->c:Ln70;

    .line 19
    .line 20
    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    .line 21
    .line 22
    .line 23
    return-void
.end method
