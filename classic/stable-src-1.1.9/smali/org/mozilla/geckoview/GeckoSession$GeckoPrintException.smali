.class public Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;
.super Ljava/lang/Exception;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GeckoPrintException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException$Codes;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field public static final ERROR_NO_ACTIVITY_CONTEXT:I = -0x5

.field public static final ERROR_NO_ACTIVITY_CONTEXT_DELEGATE:I = -0x4

.field public static final ERROR_NO_PRINT_DELEGATE:I = -0x6

.field public static final ERROR_PRINT_SETTINGS_SERVICE_NOT_AVAILABLE:I = -0x1

.field public static final ERROR_UNABLE_TO_CREATE_PRINT_SETTINGS:I = -0x2

.field public static final ERROR_UNABLE_TO_RETRIEVE_CANONICAL_BROWSING_CONTEXT:I = -0x3


# instance fields
.field public final code:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    .line 6
    .line 7
    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 9
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "GeckoPrintException: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;->code:I

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method
