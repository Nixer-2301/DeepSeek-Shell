.class public final Lu42;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lyo2;

.field public final b:Z

.field public final c:Lor2;

.field public volatile d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lyo2;ZLor2;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lu42;->d:Ljava/lang/String;

    .line 6
    .line 7
    iput-object p1, p0, Lu42;->a:Lyo2;

    .line 8
    .line 9
    iput-boolean p2, p0, Lu42;->b:Z

    .line 10
    .line 11
    iput-object p3, p0, Lu42;->c:Lor2;

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lu42;->d:Ljava/lang/String;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lu42;->a:Lyo2;

    .line 6
    .line 7
    invoke-interface {v0, p1}, Lyo2;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    check-cast p1, Ljava/lang/String;

    .line 12
    .line 13
    iput-object p1, p0, Lu42;->d:Ljava/lang/String;

    .line 14
    .line 15
    return-object p1

    .line 16
    :cond_0
    return-object v0
.end method
