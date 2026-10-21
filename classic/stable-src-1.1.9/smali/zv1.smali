.class public abstract Lzv1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lbt1;

.field public static final b:Lbt1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lbt1;

    .line 2
    .line 3
    const-string v1, "id"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lbt1;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lzv1;->a:Lbt1;

    .line 9
    .line 10
    new-instance v0, Lbt1;

    .line 11
    .line 12
    const-string v1, "type"

    .line 13
    .line 14
    invoke-direct {v0, v1}, Lbt1;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    sput-object v0, Lzv1;->b:Lbt1;

    .line 18
    .line 19
    return-void
.end method
