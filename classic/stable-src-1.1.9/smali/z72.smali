.class public abstract Lz72;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lek2;

.field public static final b:Ljava/lang/Object;

.field public static volatile c:Lbo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lek2;

    .line 2
    .line 3
    invoke-static {}, Lo32;->t()Lo32;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-direct {v0, v1}, Lek2;-><init>(Lo32;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lz72;->a:Lek2;

    .line 11
    .line 12
    new-instance v0, Ljava/lang/Object;

    .line 13
    .line 14
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 15
    .line 16
    .line 17
    sput-object v0, Lz72;->b:Ljava/lang/Object;

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    sput-object v0, Lz72;->c:Lbo;

    .line 21
    .line 22
    return-void
.end method
