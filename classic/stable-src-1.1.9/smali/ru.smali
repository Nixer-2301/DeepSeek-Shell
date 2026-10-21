.class public final synthetic Lru;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lq11;


# instance fields
.field public final synthetic c:Lyu;

.field public final synthetic j:Lq11;


# direct methods
.method public synthetic constructor <init>(Lyu;Lq11;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lru;->c:Lyu;

    .line 5
    .line 6
    iput-object p2, p0, Lru;->j:Lq11;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final i(JJLlw;Landroid/media/MediaFormat;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lru;->j:Lq11;

    .line 2
    .line 3
    move-wide v1, p1

    .line 4
    move-wide v3, p3

    .line 5
    move-object v5, p5

    .line 6
    move-object v6, p6

    .line 7
    invoke-interface/range {v0 .. v6}, Lq11;->i(JJLlw;Landroid/media/MediaFormat;)V

    .line 8
    .line 9
    .line 10
    iget-object p0, p0, Lru;->c:Lyu;

    .line 11
    .line 12
    invoke-virtual/range {p0 .. p6}, Lyu;->i(JJLlw;Landroid/media/MediaFormat;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method
