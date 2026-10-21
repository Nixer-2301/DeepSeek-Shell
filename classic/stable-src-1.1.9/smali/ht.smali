.class public final Lht;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Z

.field public final synthetic j:Lorg/mozilla/gecko/EventDispatcher;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/EventDispatcher;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lht;->j:Lorg/mozilla/gecko/EventDispatcher;

    .line 5
    .line 6
    iput-boolean p2, p0, Lht;->c:Z

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lht;->c:Z

    .line 2
    .line 3
    iget-object p0, p0, Lht;->j:Lorg/mozilla/gecko/EventDispatcher;

    .line 4
    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    invoke-static {p0}, Lorg/mozilla/gecko/EventDispatcher;->i(Lorg/mozilla/gecko/EventDispatcher;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    return-void

    .line 15
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/EventDispatcher;->disposeNative()V

    .line 16
    .line 17
    .line 18
    return-void
.end method
