.class public Lorg/mozilla/geckoview/WebExtension$InstallException;
.super Ljava/lang/Exception;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InstallException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$InstallException$StateCodes;,
        Lorg/mozilla/geckoview/WebExtension$InstallException$ErrorCodes;,
        Lorg/mozilla/geckoview/WebExtension$InstallException$Codes;
    }
.end annotation


# instance fields
.field public final code:I

.field public final extensionId:Ljava/lang/String;

.field public final extensionName:Ljava/lang/String;

.field public final extensionVersion:Ljava/lang/String;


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
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 11
    .line 12
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 13
    .line 14
    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 31
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    const/4 p1, 0x0

    .line 32
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 33
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 34
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 26
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    const/4 p1, 0x0

    .line 27
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 28
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 29
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 21
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 22
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 23
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    const/4 p1, 0x0

    .line 24
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 16
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 17
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 18
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 19
    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    return-void
.end method

.method public static fromQueryException(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 4

    .line 1
    check-cast p0, Lnt;

    .line 2
    .line 3
    iget-object p0, p0, Lnt;->c:Ljava/lang/Object;

    .line 4
    .line 5
    instance-of v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 6
    .line 7
    if-eqz v0, :cond_2

    .line 8
    .line 9
    move-object v0, p0

    .line 10
    check-cast v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 11
    .line 12
    const-string v1, "installError"

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->a(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_2

    .line 19
    .line 20
    const/4 p0, 0x0

    .line 21
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    const-string v2, "state"

    .line 26
    .line 27
    invoke-virtual {v0, p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-nez v1, :cond_0

    .line 32
    .line 33
    const/16 v3, 0xc

    .line 34
    .line 35
    if-ne v2, v3, :cond_0

    .line 36
    .line 37
    const-string v3, "cancelledByUser"

    .line 38
    .line 39
    invoke-virtual {v0, v3, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    if-eqz p0, :cond_0

    .line 44
    .line 45
    const/16 v1, -0x64

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_0
    if-nez v1, :cond_1

    .line 49
    .line 50
    const/4 p0, 0x7

    .line 51
    if-ne v2, p0, :cond_1

    .line 52
    .line 53
    const/16 v1, -0x65

    .line 54
    .line 55
    :cond_1
    :goto_0
    new-instance p0, Lorg/mozilla/geckoview/WebExtension$InstallException;

    .line 56
    .line 57
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/WebExtension$InstallException;-><init>(I)V

    .line 58
    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    .line 62
    .line 63
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "InstallException: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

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
