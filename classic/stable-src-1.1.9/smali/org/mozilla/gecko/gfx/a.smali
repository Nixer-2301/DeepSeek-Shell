.class public final Lorg/mozilla/gecko/gfx/a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lorg/mozilla/gecko/gfx/AndroidVsync;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/gfx/AndroidVsync;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/gecko/gfx/a;->c:Lorg/mozilla/gecko/gfx/AndroidVsync;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 1
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object p0, p0, Lorg/mozilla/gecko/gfx/a;->c:Lorg/mozilla/gecko/gfx/AndroidVsync;

    .line 6
    .line 7
    iput-object v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    .line 8
    .line 9
    invoke-static {p0}, Lorg/mozilla/gecko/gfx/AndroidVsync;->i(Lorg/mozilla/gecko/gfx/AndroidVsync;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object v0, p0, Lorg/mozilla/gecko/gfx/AndroidVsync;->mChoreographer:Landroid/view/Choreographer;

    .line 16
    .line 17
    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method
