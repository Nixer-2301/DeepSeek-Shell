.class public abstract Ldi;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lbi;

.field public static final b:Lci;

.field public static final c:Lci;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lbi;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Ldi;->a:Lbi;

    .line 7
    .line 8
    new-instance v0, Lci;

    .line 9
    .line 10
    const/4 v1, -0x1

    .line 11
    invoke-direct {v0, v1}, Lci;-><init>(I)V

    .line 12
    .line 13
    .line 14
    sput-object v0, Ldi;->b:Lci;

    .line 15
    .line 16
    new-instance v0, Lci;

    .line 17
    .line 18
    const/4 v1, 0x1

    .line 19
    invoke-direct {v0, v1}, Lci;-><init>(I)V

    .line 20
    .line 21
    .line 22
    sput-object v0, Ldi;->c:Lci;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public abstract a(II)Ldi;
.end method

.method public abstract b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)Ldi;
.end method

.method public abstract c(ZZ)Ldi;
.end method

.method public abstract d(ZZ)Ldi;
.end method

.method public abstract e()I
.end method
