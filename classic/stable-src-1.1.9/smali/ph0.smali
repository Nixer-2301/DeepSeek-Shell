.class public abstract Lph0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:Lww0;

.field public final b:Lpb0;

.field public c:Lpb0;

.field public d:Ljava/lang/Class;

.field public e:Z

.field public f:Ljava/util/List;

.field public g:Ljava/util/List;

.field public h:Ljava/util/List;

.field public i:Z

.field public j:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Lww0;Lpb0;Lpb0;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iput-object p1, p0, Lph0;->a:Lww0;

    .line 8
    .line 9
    iput-object p2, p0, Lph0;->b:Lpb0;

    .line 10
    .line 11
    iput-object p3, p0, Lph0;->c:Lpb0;

    .line 12
    .line 13
    const-class p1, Ljava/lang/Object;

    .line 14
    .line 15
    iput-object p1, p0, Lph0;->d:Ljava/lang/Class;

    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lph0;->e:Z

    .line 19
    .line 20
    const/4 p1, 0x1

    .line 21
    iput-boolean p1, p0, Lph0;->i:Z

    .line 22
    .line 23
    iput-object v0, p0, Lph0;->j:Ljava/lang/Boolean;

    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    const-string p0, "tag in a Node is required."

    .line 27
    .line 28
    invoke-static {p0}, Ls31;->f(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    throw v0
.end method


# virtual methods
.method public abstract a()Lrh0;
.end method

.method public final b(Ljava/lang/Class;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lph0;->d:Ljava/lang/Class;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iput-object p1, p0, Lph0;->d:Ljava/lang/Class;

    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    if-eq p0, p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return p0

    .line 5
    :cond_0
    const/4 p0, 0x1

    .line 6
    return p0
.end method
