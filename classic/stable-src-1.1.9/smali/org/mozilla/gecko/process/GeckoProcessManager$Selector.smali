.class public final Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Selector"
.end annotation


# instance fields
.field public final a:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public final b:I


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessType;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->a:Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 p1, 0x0

    .line 32
    iput p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->b:I

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessType;I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    if-eqz p2, :cond_1

    .line 5
    .line 6
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 7
    .line 8
    if-ne p1, v0, :cond_0

    .line 9
    .line 10
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessType;->determineContentProcessType()Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->a:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->a:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 18
    .line 19
    :goto_0
    iput p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->b:I

    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    const-string p0, "Invalid PID"

    .line 23
    .line 24
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const/4 p0, 0x0

    .line 28
    throw p0
.end method

.method public synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessType;Ljava/lang/Object;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;-><init>(Lorg/mozilla/gecko/process/GeckoProcessType;)V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    const/4 v1, 0x1

    .line 6
    if-ne p1, p0, :cond_1

    .line 7
    .line 8
    return v1

    .line 9
    :cond_1
    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;

    .line 10
    .line 11
    iget-object v2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->a:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 12
    .line 13
    iget-object v3, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->a:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 14
    .line 15
    if-ne v2, v3, :cond_2

    .line 16
    .line 17
    iget p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->b:I

    .line 18
    .line 19
    iget p1, p1, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->b:I

    .line 20
    .line 21
    if-ne p0, p1, :cond_2

    .line 22
    .line 23
    return v1

    .line 24
    :cond_2
    return v0
.end method

.method public final hashCode()I
    .locals 1

    .line 1
    iget v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->b:I

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->a:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 8
    .line 9
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0
.end method
