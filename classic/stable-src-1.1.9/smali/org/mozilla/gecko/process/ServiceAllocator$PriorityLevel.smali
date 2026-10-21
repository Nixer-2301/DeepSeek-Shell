.class public final enum Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;",
        ">;"
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

.field public static final enum BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

.field public static final enum FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

.field public static final enum IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;


# instance fields
.field private final mAndroidFlag:I


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;
    .locals 3

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 2
    .line 3
    sget-object v1, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 4
    .line 5
    sget-object v2, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 6
    .line 7
    filled-new-array {v0, v1, v2}, [Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 2
    .line 3
    const/16 v1, 0x40

    .line 4
    .line 5
    const-string v2, "FOREGROUND"

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-direct {v0, v2, v3, v1}, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;-><init>(Ljava/lang/String;II)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 12
    .line 13
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 14
    .line 15
    const-string v1, "BACKGROUND"

    .line 16
    .line 17
    const/4 v2, 0x1

    .line 18
    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;-><init>(Ljava/lang/String;II)V

    .line 19
    .line 20
    .line 21
    sput-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 22
    .line 23
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 24
    .line 25
    const/4 v1, 0x2

    .line 26
    const/16 v2, 0x20

    .line 27
    .line 28
    const-string v3, "IDLE"

    .line 29
    .line 30
    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;-><init>(Ljava/lang/String;II)V

    .line 31
    .line 32
    .line 33
    sput-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->IDLE:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 34
    .line 35
    invoke-static {}, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->$values()[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    sput-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->$VALUES:[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 40
    .line 41
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->mAndroidFlag:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;
    .locals 1

    .line 1
    const-class v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->$VALUES:[Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public getAndroidFlag()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->mAndroidFlag:I

    .line 2
    .line 3
    return p0
.end method
