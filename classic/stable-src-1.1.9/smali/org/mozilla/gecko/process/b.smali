.class public final synthetic Lorg/mozilla/gecko/process/b;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

.field public final synthetic j:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

.field public final synthetic k:I


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/gecko/process/b;->c:Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/gecko/process/b;->j:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 7
    .line 8
    iput p3, p0, Lorg/mozilla/gecko/process/b;->k:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->n:Lorg/mozilla/gecko/process/GeckoProcessManager;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/gecko/process/GeckoProcessManager;->l:Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    .line 4
    .line 5
    iget-object v1, p0, Lorg/mozilla/gecko/process/b;->c:Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/c;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/process/b;->j:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 15
    .line 16
    iget p0, p0, Lorg/mozilla/gecko/process/b;->k:I

    .line 17
    .line 18
    invoke-virtual {v0, v1, p0}, Lks0;->d(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    .line 19
    .line 20
    .line 21
    return-void
.end method
