.class public final Lxm1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static volatile b:Lxm1;

.field public static final c:Lxm1;


# instance fields
.field public final a:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lxm1;

    .line 2
    .line 3
    invoke-direct {v0}, Lxm1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lxm1;->c:Lxm1;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 5
    .line 6
    iput-object v0, p0, Lxm1;->a:Ljava/util/Map;

    .line 7
    .line 8
    return-void
.end method
