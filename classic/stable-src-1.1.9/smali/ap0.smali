.class public final Lap0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final b:Ljava/util/LinkedHashMap;

.field public c:Lvq;

.field public d:Luq;

.field public e:Lzl0;

.field public f:Z

.field public g:Ljava/util/HashMap;

.field public h:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "\n|\u0085|\u2028|\u2029"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public constructor <init>()V
    .locals 1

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
    iput-object v0, p0, Lap0;->a:Ljava/util/HashMap;

    .line 10
    .line 11
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lap0;->b:Ljava/util/LinkedHashMap;

    .line 17
    .line 18
    sget-object v0, Lvq;->n:Lvq;

    .line 19
    .line 20
    iput-object v0, p0, Lap0;->c:Lvq;

    .line 21
    .line 22
    sget-object v0, Luq;->l:Luq;

    .line 23
    .line 24
    iput-object v0, p0, Lap0;->d:Luq;

    .line 25
    .line 26
    new-instance v0, Lyc;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    .line 29
    .line 30
    .line 31
    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lap0;->f:Z

    .line 33
    .line 34
    return-void
.end method


# virtual methods
.method public final a()Lzl0;
    .locals 1

    .line 1
    iget-object v0, p0, Lap0;->e:Lzl0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lzl0;

    .line 6
    .line 7
    invoke-direct {v0}, Lzl0;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lap0;->e:Lzl0;

    .line 11
    .line 12
    :cond_0
    iget-object p0, p0, Lap0;->e:Lzl0;

    .line 13
    .line 14
    return-object p0
.end method
