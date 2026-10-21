.class public abstract Lk32;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final a:Lpr1;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    sget-object v0, Lts1;->k:Lts1;

    .line 2
    .line 3
    sget-object v1, Lts1;->m:Lts1;

    .line 4
    .line 5
    invoke-static {}, Lh32;->t()Lh32;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    new-instance v3, Lpr1;

    .line 10
    .line 11
    invoke-direct {v3, v0, v1, v2}, Lpr1;-><init>(Lts1;Lts1;Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    sput-object v3, Lk32;->a:Lpr1;

    .line 15
    .line 16
    return-void
.end method
