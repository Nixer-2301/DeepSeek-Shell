.class public final Lx9;
.super Landroid/media/AudioTrack$StreamEventCallback;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:Ly9;


# direct methods
.method public constructor <init>(Ly9;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lx9;->a:Ly9;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/media/AudioTrack$StreamEventCallback;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onDataRequest(Landroid/media/AudioTrack;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lx9;->a:Ly9;

    .line 2
    .line 3
    iget-object p0, p0, Ly9;->c:Lz9;

    .line 4
    .line 5
    iget-object p0, p0, Lz9;->j:Lf80;

    .line 6
    .line 7
    new-instance p1, Lw9;

    .line 8
    .line 9
    const/4 p2, 0x0

    .line 10
    invoke-direct {p1, p2}, Lw9;-><init>(I)V

    .line 11
    .line 12
    .line 13
    const/4 p2, -0x1

    .line 14
    invoke-virtual {p0, p2, p1}, Lf80;->e(ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final onPresentationEnded(Landroid/media/AudioTrack;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lx9;->a:Ly9;

    .line 2
    .line 3
    iget-object p0, p0, Ly9;->c:Lz9;

    .line 4
    .line 5
    iget-object p0, p0, Lz9;->j:Lf80;

    .line 6
    .line 7
    new-instance p1, Lw9;

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    invoke-direct {p1, v0}, Lw9;-><init>(I)V

    .line 11
    .line 12
    .line 13
    const/4 v0, -0x1

    .line 14
    invoke-virtual {p0, v0, p1}, Lf80;->e(ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final onTearDown(Landroid/media/AudioTrack;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lx9;->a:Ly9;

    .line 2
    .line 3
    iget-object p0, p0, Ly9;->c:Lz9;

    .line 4
    .line 5
    iget-object p0, p0, Lz9;->j:Lf80;

    .line 6
    .line 7
    new-instance p1, Lw9;

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-direct {p1, v0}, Lw9;-><init>(I)V

    .line 11
    .line 12
    .line 13
    const/4 v0, -0x1

    .line 14
    invoke-virtual {p0, v0, p1}, Lf80;->e(ILc80;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
