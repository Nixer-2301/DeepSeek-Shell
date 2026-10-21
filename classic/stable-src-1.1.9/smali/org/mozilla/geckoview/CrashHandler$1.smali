.class Lorg/mozilla/geckoview/CrashHandler$1;
.super Lorg/mozilla/geckoview/CrashHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/CrashHandler;->createDefaultCrashHandler(Landroid/content/Context;)Lorg/mozilla/geckoview/CrashHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    sget-object p1, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 6
    .line 7
    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    const-string p2, "Fennec"

    .line 12
    .line 13
    invoke-virtual {p0, p1, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    sget-object p1, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 17
    .line 18
    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    const-string p2, "{aa3c5121-dab2-40e2-81ca-7ea25febc110}"

    .line 23
    .line 24
    invoke-virtual {p0, p1, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    sget-object p1, Lorg/mozilla/geckoview/CrashReport$Annotation;->Version:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 28
    .line 29
    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    const-string p2, "155.0.1"

    .line 34
    .line 35
    invoke-virtual {p0, p1, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    sget-object p1, Lorg/mozilla/geckoview/CrashReport$Annotation;->BuildID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 39
    .line 40
    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    const-string p2, "20260903215306"

    .line 45
    .line 46
    invoke-virtual {p0, p1, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    sget-object p1, Lorg/mozilla/geckoview/CrashReport$Annotation;->Vendor:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 50
    .line 51
    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    const-string p2, "Mozilla"

    .line 56
    .line 57
    invoke-virtual {p0, p1, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    sget-object p1, Lorg/mozilla/geckoview/CrashReport$Annotation;->ReleaseChannel:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 61
    .line 62
    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    const-string p2, "release"

    .line 67
    .line 68
    invoke-virtual {p0, p1, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    return-object p0
.end method

.method public reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method
