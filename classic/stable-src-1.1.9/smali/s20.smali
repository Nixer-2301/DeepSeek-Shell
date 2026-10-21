.class public final Ls20;
.super Lq20;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final k:I

.field public final l:Ljava/util/Map;


# direct methods
.method public constructor <init>(ILyl;Ljava/util/Map;)V
    .locals 2

    .line 1
    const-string v0, "Response code: "

    .line 2
    .line 3
    invoke-static {p1, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/16 v1, 0x7d4

    .line 8
    .line 9
    invoke-direct {p0, v0, p2, v1}, Lq20;-><init>(Ljava/lang/String;Ljava/io/IOException;I)V

    .line 10
    .line 11
    .line 12
    iput p1, p0, Ls20;->k:I

    .line 13
    .line 14
    iput-object p3, p0, Ls20;->l:Ljava/util/Map;

    .line 15
    .line 16
    return-void
.end method
