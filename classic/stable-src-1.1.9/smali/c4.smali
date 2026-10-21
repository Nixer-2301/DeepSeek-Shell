.class public final Lc4;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:I

.field public final synthetic j:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 1
    iput p2, p0, Lc4;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lc4;->j:Landroid/content/Context;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget v0, p0, Lc4;->c:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "input"

    .line 5
    .line 6
    iget-object p0, p0, Lc4;->j:Landroid/content/Context;

    .line 7
    .line 8
    packed-switch v0, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 12
    .line 13
    invoke-static {}, Lux0;->c()V

    .line 14
    .line 15
    .line 16
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Landroid/hardware/input/InputManager;

    .line 25
    .line 26
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->d:Ld4;

    .line 27
    .line 28
    invoke-virtual {p0, v0}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    .line 29
    .line 30
    .line 31
    const/4 p0, 0x0

    .line 32
    sput-object p0, Lorg/mozilla/gecko/AndroidGamepadManager;->d:Ld4;

    .line 33
    .line 34
    sget-object p0, Lorg/mozilla/gecko/AndroidGamepadManager;->c:Landroid/util/SparseArray;

    .line 35
    .line 36
    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    .line 37
    .line 38
    .line 39
    sget-object p0, Lorg/mozilla/gecko/AndroidGamepadManager;->b:Landroid/util/SparseArray;

    .line 40
    .line 41
    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    .line 42
    .line 43
    .line 44
    sput-boolean v1, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 45
    .line 46
    :cond_0
    return-void

    .line 47
    :pswitch_0
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 48
    .line 49
    invoke-static {}, Lux0;->c()V

    .line 50
    .line 51
    .line 52
    sget-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 53
    .line 54
    if-nez v0, :cond_5

    .line 55
    .line 56
    const/4 v0, 0x1

    .line 57
    sput-boolean v0, Lorg/mozilla/gecko/AndroidGamepadManager;->a:Z

    .line 58
    .line 59
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    if-nez v0, :cond_1

    .line 64
    .line 65
    goto :goto_2

    .line 66
    :cond_1
    :goto_0
    array-length v3, v0

    .line 67
    if-ge v1, v3, :cond_4

    .line 68
    .line 69
    aget v3, v0, v1

    .line 70
    .line 71
    invoke-static {v3}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    .line 72
    .line 73
    .line 74
    move-result-object v3

    .line 75
    if-nez v3, :cond_2

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_2
    invoke-virtual {v3}, Landroid/view/InputDevice;->getSources()I

    .line 79
    .line 80
    .line 81
    move-result v4

    .line 82
    const/16 v5, 0x401

    .line 83
    .line 84
    and-int/2addr v4, v5

    .line 85
    if-eq v4, v5, :cond_3

    .line 86
    .line 87
    goto :goto_1

    .line 88
    :cond_3
    invoke-static {v3}, Lorg/mozilla/gecko/AndroidGamepadManager;->a(Landroid/view/InputDevice;)V

    .line 89
    .line 90
    .line 91
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 92
    .line 93
    goto :goto_0

    .line 94
    :cond_4
    :goto_2
    new-instance v0, Ld4;

    .line 95
    .line 96
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 97
    .line 98
    .line 99
    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->d:Ld4;

    .line 100
    .line 101
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    check-cast p0, Landroid/hardware/input/InputManager;

    .line 106
    .line 107
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager;->d:Ld4;

    .line 108
    .line 109
    sget-object v1, Lux0;->b:Landroid/os/Handler;

    .line 110
    .line 111
    invoke-virtual {p0, v0, v1}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 112
    .line 113
    .line 114
    :cond_5
    return-void

    .line 115
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
