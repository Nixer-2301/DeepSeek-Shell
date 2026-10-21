.class public final Lpr1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lv6;


# direct methods
.method public constructor <init>(Lts1;Lts1;Ljava/lang/Object;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lv6;

    .line 5
    .line 6
    const/16 v1, 0x1c

    .line 7
    .line 8
    invoke-direct {v0, p1, p2, p3, v1}, Lv6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lpr1;->a:Lv6;

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final a()Lv6;
    .locals 0

    .line 1
    iget-object p0, p0, Lpr1;->a:Lv6;

    .line 2
    .line 3
    return-object p0
.end method
