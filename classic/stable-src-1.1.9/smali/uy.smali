.class public Luy;
.super Lorg/mozilla/gecko/process/c;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public constructor <init>(Lls0;Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 2
    .line 3
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/gecko/process/c;-><init>(Lls0;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)V

    .line 4
    .line 5
    .line 6
    invoke-static {p2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->i(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    if-nez p0, :cond_0

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string p0, "Attempt to create a NonContentConnection as CONTENT"

    .line 14
    .line 15
    invoke-static {p0}, Loy;->f(Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    const/4 p0, 0x0

    .line 19
    throw p0
.end method


# virtual methods
.method public i()V
    .locals 2

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Lks0;->d(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public j()V
    .locals 2

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Lks0;->d(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    .line 5
    .line 6
    .line 7
    return-void
.end method
