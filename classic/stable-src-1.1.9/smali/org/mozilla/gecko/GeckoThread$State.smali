.class public final enum Lorg/mozilla/gecko/GeckoThread$State;
.super Ljava/lang/Enum;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lch0;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/GeckoThread$State;",
        ">;",
        "Lch0;"
    }
.end annotation


# static fields
.field public static final enum EXITED:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final enum EXITING:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final enum INITIAL:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final enum JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final enum LAUNCHED:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final enum LIBS_READY:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final enum MOZGLUE_READY:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final enum PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final enum RESTARTING:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final enum RUNNING:Lorg/mozilla/gecko/GeckoThread$State;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final synthetic j:[Lorg/mozilla/gecko/GeckoThread$State;


# instance fields
.field public final c:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 1
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$State;

    .line 2
    .line 3
    const-string v1, "INITIAL"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    .line 10
    .line 11
    new-instance v1, Lorg/mozilla/gecko/GeckoThread$State;

    .line 12
    .line 13
    const-string v3, "LAUNCHED"

    .line 14
    .line 15
    const/4 v4, 0x1

    .line 16
    invoke-direct {v1, v3, v4, v4}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lorg/mozilla/gecko/GeckoThread$State;->LAUNCHED:Lorg/mozilla/gecko/GeckoThread$State;

    .line 20
    .line 21
    move v3, v2

    .line 22
    new-instance v2, Lorg/mozilla/gecko/GeckoThread$State;

    .line 23
    .line 24
    const-string v4, "MOZGLUE_READY"

    .line 25
    .line 26
    const/4 v5, 0x2

    .line 27
    invoke-direct {v2, v4, v5, v5}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 28
    .line 29
    .line 30
    sput-object v2, Lorg/mozilla/gecko/GeckoThread$State;->MOZGLUE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 31
    .line 32
    move v4, v3

    .line 33
    new-instance v3, Lorg/mozilla/gecko/GeckoThread$State;

    .line 34
    .line 35
    const-string v6, "LIBS_READY"

    .line 36
    .line 37
    const/4 v7, 0x3

    .line 38
    invoke-direct {v3, v6, v7, v7}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 39
    .line 40
    .line 41
    sput-object v3, Lorg/mozilla/gecko/GeckoThread$State;->LIBS_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 42
    .line 43
    move v6, v4

    .line 44
    new-instance v4, Lorg/mozilla/gecko/GeckoThread$State;

    .line 45
    .line 46
    const-string v8, "JNI_READY"

    .line 47
    .line 48
    const/4 v9, 0x4

    .line 49
    invoke-direct {v4, v8, v9, v9}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 50
    .line 51
    .line 52
    sput-object v4, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 53
    .line 54
    move v8, v5

    .line 55
    new-instance v5, Lorg/mozilla/gecko/GeckoThread$State;

    .line 56
    .line 57
    const-string v9, "PROFILE_READY"

    .line 58
    .line 59
    const/4 v10, 0x5

    .line 60
    invoke-direct {v5, v9, v10, v10}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 61
    .line 62
    .line 63
    sput-object v5, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 64
    .line 65
    move v9, v6

    .line 66
    new-instance v6, Lorg/mozilla/gecko/GeckoThread$State;

    .line 67
    .line 68
    const-string v10, "RUNNING"

    .line 69
    .line 70
    const/4 v11, 0x6

    .line 71
    invoke-direct {v6, v10, v11, v11}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 72
    .line 73
    .line 74
    sput-object v6, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 75
    .line 76
    move v10, v7

    .line 77
    new-instance v7, Lorg/mozilla/gecko/GeckoThread$State;

    .line 78
    .line 79
    const-string v11, "EXITING"

    .line 80
    .line 81
    const/4 v12, 0x7

    .line 82
    invoke-direct {v7, v11, v12, v10}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 83
    .line 84
    .line 85
    sput-object v7, Lorg/mozilla/gecko/GeckoThread$State;->EXITING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 86
    .line 87
    move v11, v8

    .line 88
    new-instance v8, Lorg/mozilla/gecko/GeckoThread$State;

    .line 89
    .line 90
    const-string v12, "RESTARTING"

    .line 91
    .line 92
    const/16 v13, 0x8

    .line 93
    .line 94
    invoke-direct {v8, v12, v13, v10}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 95
    .line 96
    .line 97
    sput-object v8, Lorg/mozilla/gecko/GeckoThread$State;->RESTARTING:Lorg/mozilla/gecko/GeckoThread$State;

    .line 98
    .line 99
    move v10, v9

    .line 100
    new-instance v9, Lorg/mozilla/gecko/GeckoThread$State;

    .line 101
    .line 102
    const-string v12, "CORRUPT_APK"

    .line 103
    .line 104
    const/16 v13, 0x9

    .line 105
    .line 106
    invoke-direct {v9, v12, v13, v11}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 107
    .line 108
    .line 109
    move v11, v10

    .line 110
    new-instance v10, Lorg/mozilla/gecko/GeckoThread$State;

    .line 111
    .line 112
    const-string v12, "EXITED"

    .line 113
    .line 114
    const/16 v13, 0xa

    .line 115
    .line 116
    invoke-direct {v10, v12, v13, v11}, Lorg/mozilla/gecko/GeckoThread$State;-><init>(Ljava/lang/String;II)V

    .line 117
    .line 118
    .line 119
    sput-object v10, Lorg/mozilla/gecko/GeckoThread$State;->EXITED:Lorg/mozilla/gecko/GeckoThread$State;

    .line 120
    .line 121
    filled-new-array/range {v0 .. v10}, [Lorg/mozilla/gecko/GeckoThread$State;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    sput-object v0, Lorg/mozilla/gecko/GeckoThread$State;->j:[Lorg/mozilla/gecko/GeckoThread$State;

    .line 126
    .line 127
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lorg/mozilla/gecko/GeckoThread$State;->c:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoThread$State;
    .locals 1

    .line 1
    const-class v0, Lorg/mozilla/gecko/GeckoThread$State;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lorg/mozilla/gecko/GeckoThread$State;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/GeckoThread$State;
    .locals 1

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->j:[Lorg/mozilla/gecko/GeckoThread$State;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lorg/mozilla/gecko/GeckoThread$State;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lorg/mozilla/gecko/GeckoThread$State;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final is(Lch0;)Z
    .locals 0

    .line 1
    if-ne p0, p1, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_0
    const/4 p0, 0x0

    .line 6
    return p0
.end method

.method public final isAtLeast(Lch0;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Lorg/mozilla/gecko/GeckoThread$State;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast p1, Lorg/mozilla/gecko/GeckoThread$State;

    .line 6
    .line 7
    iget p1, p1, Lorg/mozilla/gecko/GeckoThread$State;->c:I

    .line 8
    .line 9
    iget p0, p0, Lorg/mozilla/gecko/GeckoThread$State;->c:I

    .line 10
    .line 11
    if-lt p0, p1, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
