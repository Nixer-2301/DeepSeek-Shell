.class public final Lnx2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final e:Ljx2;

.field public static final f:Llx2;


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final b:Ljava/util/HashMap;

.field public final c:Ljx2;

.field public d:Llx2;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljx2;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Ljx2;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lnx2;->e:Ljx2;

    .line 8
    .line 9
    new-instance v0, Llx2;

    .line 10
    .line 11
    invoke-direct {v0, v1}, Llx2;-><init>(I)V

    .line 12
    .line 13
    .line 14
    sput-object v0, Lnx2;->f:Llx2;

    .line 15
    .line 16
    return-void
.end method

.method public synthetic constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnx2;->a:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    .line 38
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnx2;->b:Ljava/util/HashMap;

    const/4 v0, 0x0

    iput-object v0, p0, Lnx2;->d:Llx2;

    .line 39
    sget-object v0, Lbw1;->a:Ljx2;

    iput-object v0, p0, Lnx2;->c:Ljx2;

    return-void
.end method

.method public constructor <init>(Lnx2;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lnx2;->a:Ljava/util/HashMap;

    .line 10
    .line 11
    new-instance v1, Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Lnx2;->b:Ljava/util/HashMap;

    .line 17
    .line 18
    iget-object v2, p1, Lnx2;->a:Ljava/util/HashMap;

    .line 19
    .line 20
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 21
    .line 22
    .line 23
    iget-object v0, p1, Lnx2;->b:Ljava/util/HashMap;

    .line 24
    .line 25
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 26
    .line 27
    .line 28
    iget-object v0, p1, Lnx2;->c:Ljx2;

    .line 29
    .line 30
    iput-object v0, p0, Lnx2;->c:Ljx2;

    .line 31
    .line 32
    iget-object p1, p1, Lnx2;->d:Llx2;

    .line 33
    .line 34
    iput-object p1, p0, Lnx2;->d:Llx2;

    .line 35
    .line 36
    return-void
.end method


# virtual methods
.method public a(Lsv2;Ljava/lang/Object;Lyw2;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lnx2;->a:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljx2;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0, p1, p2, p3}, Ljx2;->a(Lsv2;Ljava/lang/Object;Lyw2;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    iget-object p0, p0, Lnx2;->c:Ljx2;

    .line 16
    .line 17
    invoke-virtual {p0, p1, p2, p3}, Ljx2;->a(Lsv2;Ljava/lang/Object;Lyw2;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public b(Lsv2;Ljava/util/Iterator;Lyw2;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lnx2;->b:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Llx2;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0, p1, p2, p3}, Llx2;->a(Lsv2;Ljava/util/Iterator;Lyw2;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    iget-object v0, p0, Lnx2;->d:Llx2;

    .line 16
    .line 17
    if-nez v0, :cond_1

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_1
    iget-object v1, p0, Lnx2;->a:Ljava/util/HashMap;

    .line 21
    .line 22
    invoke-virtual {v1, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-nez v1, :cond_2

    .line 27
    .line 28
    invoke-virtual {v0, p1, p2, p3}, Llx2;->a(Lsv2;Ljava/util/Iterator;Lyw2;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_2
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_3

    .line 37
    .line 38
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {p0, p1, v0, p3}, Lnx2;->a(Lsv2;Ljava/lang/Object;Lyw2;)V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_3
    return-void
.end method
