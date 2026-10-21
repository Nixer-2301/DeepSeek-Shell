.class public final Lorg/mozilla/gecko/process/g;
.super Luy;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final p:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;


# instance fields
.field public n:Z

.field public o:Z


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    const/4 v0, 0x2

    .line 2
    new-array v1, v0, [I

    .line 3
    .line 4
    const/4 v2, 0x1

    .line 5
    aput v0, v1, v2

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    aput v0, v1, v3

    .line 9
    .line 10
    const-class v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 11
    .line 12
    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, [[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 17
    .line 18
    aget-object v1, v0, v3

    .line 19
    .line 20
    sget-object v4, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 21
    .line 22
    aput-object v4, v1, v3

    .line 23
    .line 24
    aget-object v1, v0, v3

    .line 25
    .line 26
    sget-object v5, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 27
    .line 28
    aput-object v5, v1, v2

    .line 29
    .line 30
    aget-object v1, v0, v2

    .line 31
    .line 32
    aput-object v4, v1, v3

    .line 33
    .line 34
    sget-object v3, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 35
    .line 36
    aput-object v3, v1, v2

    .line 37
    .line 38
    sput-object v0, Lorg/mozilla/gecko/process/g;->p:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 39
    .line 40
    return-void
.end method


# virtual methods
.method public final i()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/g;->n:Z

    .line 3
    .line 4
    sget-object v1, Lorg/mozilla/gecko/process/g;->p:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 5
    .line 6
    aget-object v1, v1, v0

    .line 7
    .line 8
    iget-boolean v2, p0, Lorg/mozilla/gecko/process/g;->o:Z

    .line 9
    .line 10
    aget-object v1, v1, v2

    .line 11
    .line 12
    invoke-virtual {p0, v1, v0}, Lks0;->d(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final j()V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lorg/mozilla/gecko/process/g;->n:Z

    .line 3
    .line 4
    sget-object v1, Lorg/mozilla/gecko/process/g;->p:[[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 5
    .line 6
    aget-object v0, v1, v0

    .line 7
    .line 8
    iget-boolean v1, p0, Lorg/mozilla/gecko/process/g;->o:Z

    .line 9
    .line 10
    aget-object v0, v0, v1

    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    invoke-virtual {p0, v0, v1}, Lks0;->d(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Z

    .line 14
    .line 15
    .line 16
    return-void
.end method
