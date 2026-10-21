.class public abstract Lw81;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lwn1;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    sget-object v0, Lwo1;->k:Lwo1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    sget-object v2, Lwo1;->n:Lwo1;

    .line 9
    .line 10
    invoke-static {}, La91;->o()La91;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    new-instance v4, Lwn1;

    .line 15
    .line 16
    invoke-direct {v4, v0, v1, v2, v3}, Lwn1;-><init>(Lwo1;Ljava/lang/Object;Lwo1;Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    sput-object v4, Lw81;->a:Lwn1;

    .line 20
    .line 21
    return-void
.end method
