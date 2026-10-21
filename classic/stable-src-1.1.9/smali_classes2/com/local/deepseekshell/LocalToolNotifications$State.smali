.class final enum Lcom/local/deepseekshell/LocalToolNotifications$State;
.super Ljava/lang/Enum;
.source "LocalToolNotifications.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/local/deepseekshell/LocalToolNotifications;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/local/deepseekshell/LocalToolNotifications$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/local/deepseekshell/LocalToolNotifications$State;

.field public static final enum NEEDS_AUTHORIZATION:Lcom/local/deepseekshell/LocalToolNotifications$State;

.field public static final enum READY:Lcom/local/deepseekshell/LocalToolNotifications$State;

.field public static final enum WAITING_FOR_SERVICE:Lcom/local/deepseekshell/LocalToolNotifications$State;


# direct methods
.method private static synthetic $values()[Lcom/local/deepseekshell/LocalToolNotifications$State;
    .locals 3

    .line 17
    sget-object v0, Lcom/local/deepseekshell/LocalToolNotifications$State;->NEEDS_AUTHORIZATION:Lcom/local/deepseekshell/LocalToolNotifications$State;

    sget-object v1, Lcom/local/deepseekshell/LocalToolNotifications$State;->WAITING_FOR_SERVICE:Lcom/local/deepseekshell/LocalToolNotifications$State;

    sget-object v2, Lcom/local/deepseekshell/LocalToolNotifications$State;->READY:Lcom/local/deepseekshell/LocalToolNotifications$State;

    filled-new-array {v0, v1, v2}, [Lcom/local/deepseekshell/LocalToolNotifications$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 17
    new-instance v0, Lcom/local/deepseekshell/LocalToolNotifications$State;

    const-string v1, "NEEDS_AUTHORIZATION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/local/deepseekshell/LocalToolNotifications$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/local/deepseekshell/LocalToolNotifications$State;->NEEDS_AUTHORIZATION:Lcom/local/deepseekshell/LocalToolNotifications$State;

    new-instance v0, Lcom/local/deepseekshell/LocalToolNotifications$State;

    const-string v1, "WAITING_FOR_SERVICE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/local/deepseekshell/LocalToolNotifications$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/local/deepseekshell/LocalToolNotifications$State;->WAITING_FOR_SERVICE:Lcom/local/deepseekshell/LocalToolNotifications$State;

    new-instance v0, Lcom/local/deepseekshell/LocalToolNotifications$State;

    const-string v1, "READY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/local/deepseekshell/LocalToolNotifications$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/local/deepseekshell/LocalToolNotifications$State;->READY:Lcom/local/deepseekshell/LocalToolNotifications$State;

    invoke-static {}, Lcom/local/deepseekshell/LocalToolNotifications$State;->$values()[Lcom/local/deepseekshell/LocalToolNotifications$State;

    move-result-object v0

    sput-object v0, Lcom/local/deepseekshell/LocalToolNotifications$State;->$VALUES:[Lcom/local/deepseekshell/LocalToolNotifications$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/local/deepseekshell/LocalToolNotifications$State;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 17
    const-class v0, Lcom/local/deepseekshell/LocalToolNotifications$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/local/deepseekshell/LocalToolNotifications$State;

    return-object p0
.end method

.method public static values()[Lcom/local/deepseekshell/LocalToolNotifications$State;
    .locals 1

    .line 17
    sget-object v0, Lcom/local/deepseekshell/LocalToolNotifications$State;->$VALUES:[Lcom/local/deepseekshell/LocalToolNotifications$State;

    invoke-virtual {v0}, [Lcom/local/deepseekshell/LocalToolNotifications$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/local/deepseekshell/LocalToolNotifications$State;

    return-object v0
.end method
