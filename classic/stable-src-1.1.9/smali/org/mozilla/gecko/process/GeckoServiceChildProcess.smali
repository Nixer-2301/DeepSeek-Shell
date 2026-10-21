.class public Lorg/mozilla/gecko/process/GeckoServiceChildProcess;
.super Landroid/app/Service;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static j:Lt30; = null

.field public static k:Ljava/lang/String; = null

.field public static l:I = 0x1


# instance fields
.field public final c:Landroid/os/Binder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->a()Landroid/os/Binder;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->c:Landroid/os/Binder;

    .line 9
    .line 10
    return-void
.end method

.method private static getEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->j:Lt30;

    .line 2
    .line 3
    move-object v1, p0

    .line 4
    move-wide v2, p1

    .line 5
    move-wide v4, p3

    .line 6
    invoke-interface/range {v0 .. v5}, Lt30;->E(Lorg/mozilla/gecko/IGeckoEditableChild;JJ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    .line 8
    .line 9
    return-void

    .line 10
    :catch_0
    move-exception v0

    .line 11
    move-object p0, v0

    .line 12
    const-string p1, "ServiceChildProcess"

    .line 13
    .line 14
    const-string p2, "Cannot get editable"

    .line 15
    .line 16
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public a()Landroid/os/Binder;
    .locals 0

    .line 1
    new-instance p0, Lfz;

    .line 2
    .line 3
    invoke-direct {p0}, Lfz;-><init>()V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x3

    .line 5
    sput p1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->l:I

    .line 6
    .line 7
    iget-object p0, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->c:Landroid/os/Binder;

    .line 8
    .line 9
    return-object p0
.end method

.method public final onCreate()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    .line 5
    .line 6
    const-string v1, "onCreate"

    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 12
    .line 13
    const/16 v2, 0x1c

    .line 14
    .line 15
    if-lt v1, v2, :cond_0

    .line 16
    .line 17
    const-string v1, ", process name: "

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    :cond_0
    const-string v1, "ServiceChildProcess"

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    sget v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->l:I

    .line 39
    .line 40
    const/4 v1, 0x2

    .line 41
    const/4 v2, 0x1

    .line 42
    if-ne v0, v2, :cond_1

    .line 43
    .line 44
    sput v1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->l:I

    .line 45
    .line 46
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->q:Landroid/content/Context;

    .line 51
    .line 52
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->d()Z

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    .line 57
    .line 58
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    sget v3, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->l:I

    .line 67
    .line 68
    if-eq v3, v2, :cond_6

    .line 69
    .line 70
    if-eq v3, v1, :cond_5

    .line 71
    .line 72
    const/4 v1, 0x3

    .line 73
    if-eq v3, v1, :cond_4

    .line 74
    .line 75
    const/4 v1, 0x4

    .line 76
    if-eq v3, v1, :cond_3

    .line 77
    .line 78
    const/4 v1, 0x5

    .line 79
    if-eq v3, v1, :cond_2

    .line 80
    .line 81
    const-string v1, "null"

    .line 82
    .line 83
    goto :goto_0

    .line 84
    :cond_2
    const-string v1, "DESTROYED"

    .line 85
    .line 86
    goto :goto_0

    .line 87
    :cond_3
    const-string v1, "STARTED"

    .line 88
    .line 89
    goto :goto_0

    .line 90
    :cond_4
    const-string v1, "BOUND"

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_5
    const-string v1, "CREATED"

    .line 94
    .line 95
    goto :goto_0

    .line 96
    :cond_6
    const-string v1, "NEW"

    .line 97
    .line 98
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    .line 99
    .line 100
    const-string v3, "Cannot reuse process "

    .line 101
    .line 102
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    const-string p0, ": "

    .line 109
    .line 110
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    throw v0
.end method

.method public final onDestroy()V
    .locals 1

    .line 1
    const-string p0, "ServiceChildProcess"

    .line 2
    .line 3
    const-string v0, "Destroying GeckoServiceChildProcess"

    .line 4
    .line 5
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    const/4 p0, 0x5

    .line 9
    sput p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->l:I

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    .line 13
    .line 14
    .line 15
    return-void
.end method
