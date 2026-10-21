.class public final synthetic Lqx;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

.field public final synthetic b:J


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lqx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 5
    .line 6
    iput-wide p2, p0, Lqx;->b:J

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lqx;->a:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 2
    .line 3
    iget-wide v1, p0, Lqx;->b:J

    .line 4
    .line 5
    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->i(Lorg/mozilla/gecko/media/GeckoHlsPlayer;J)Ljava/lang/Boolean;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method
