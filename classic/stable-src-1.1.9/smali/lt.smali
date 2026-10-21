.class public final Llt;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Z

.field public final synthetic j:Lorg/mozilla/gecko/util/EventCallback;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(ZLorg/mozilla/gecko/util/EventCallback;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Llt;->c:Z

    .line 5
    .line 6
    iput-object p2, p0, Llt;->j:Lorg/mozilla/gecko/util/EventCallback;

    .line 7
    .line 8
    iput-object p3, p0, Llt;->k:Ljava/lang/Object;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Llt;->k:Ljava/lang/Object;

    .line 2
    .line 3
    iget-boolean v1, p0, Llt;->c:Z

    .line 4
    .line 5
    iget-object p0, p0, Llt;->j:Lorg/mozilla/gecko/util/EventCallback;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-interface {p0, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    invoke-interface {p0, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
