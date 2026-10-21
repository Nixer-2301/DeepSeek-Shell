.class public final Lorg/mozilla/gecko/media/b;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lgy;


# instance fields
.field public final c:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

.field public final j:Lorg/mozilla/gecko/media/MediaDrmProxy;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/MediaDrmProxy;Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lorg/mozilla/gecko/media/b;->c:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 5
    .line 6
    iput-object p1, p0, Lorg/mozilla/gecko/media/b;->j:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onRejectPromise(ILjava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/b;->j:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 2
    .line 3
    iget-boolean v0, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->a:Z

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/media/b;->c:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 8
    .line 9
    invoke-interface {p0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onRejectPromise(ILjava/lang/String;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public final onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/b;->j:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 2
    .line 3
    iget-boolean v0, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->a:Z

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/media/b;->c:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 8
    .line 9
    invoke-interface {p0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public final onSessionClosed(I[B)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/b;->j:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 2
    .line 3
    iget-boolean v0, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->a:Z

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/media/b;->c:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 8
    .line 9
    invoke-interface {p0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionClosed(I[B)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public final onSessionCreated(II[B[B)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/b;->j:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 2
    .line 3
    iget-boolean v0, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->a:Z

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/media/b;->c:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 8
    .line 9
    invoke-interface {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionCreated(II[B[B)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public final onSessionError([BLjava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/b;->j:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 2
    .line 3
    iget-boolean v0, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->a:Z

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/media/b;->c:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 8
    .line 9
    invoke-interface {p0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionError([BLjava/lang/String;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public final onSessionMessage([BI[B)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/b;->j:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 2
    .line 3
    iget-boolean v0, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->a:Z

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/media/b;->c:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 8
    .line 9
    invoke-interface {p0, p1, p2, p3}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionMessage([BI[B)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public final onSessionUpdated(I[B)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/media/b;->j:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 2
    .line 3
    iget-boolean v0, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->a:Z

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/media/b;->c:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 8
    .line 9
    invoke-interface {p0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionUpdated(I[B)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method
