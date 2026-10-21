.class public Lorg/mozilla/gecko/GeckoSystemStateListener;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;


# static fields
.field public static final i:Lorg/mozilla/gecko/GeckoSystemStateListener;

.field public static j:Landroid/content/Context;


# instance fields
.field public a:Z

.field public b:Ljz;

.field public c:Landroid/hardware/input/InputManager;

.field public d:Z

.field public e:Lorg/mozilla/gecko/h;

.field public volatile f:I

.field public volatile g:I

.field public h:Lkz;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->i:Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 7
    .line 8
    return-void
.end method

.method public static b()V
    .locals 4

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    .line 2
    .line 3
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->c(Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->nativeOnDeviceChanged()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const/4 v1, 0x0

    .line 14
    new-array v1, v1, [Ljava/lang/Object;

    .line 15
    .line 16
    const-class v2, Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 17
    .line 18
    const-string v3, "nativeOnDeviceChanged"

    .line 19
    .line 20
    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->h(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method private static getAllPointerCapabilities()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->i:Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 2
    .line 3
    iget v0, v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->f:I

    .line 4
    .line 5
    return v0
.end method

.method private static getPointingDeviceKinds()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->i:Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 2
    .line 3
    iget v0, v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->g:I

    .line 4
    .line 5
    return v0
.end method

.method private static isInvertedColors()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "accessibility_display_inversion_enabled"

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v1, 0x1

    .line 15
    if-ne v0, v1, :cond_0

    .line 16
    .line 17
    return v1

    .line 18
    :cond_0
    return v2
.end method

.method private static native nativeOnDeviceChanged()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static prefersContrast()Z
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "high_text_contrast_enabled"

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v1, 0x1

    .line 15
    if-ne v0, v1, :cond_0

    .line 16
    .line 17
    move v0, v1

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    move v0, v2

    .line 20
    :goto_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 21
    .line 22
    const/16 v4, 0x22

    .line 23
    .line 24
    if-lt v3, v4, :cond_1

    .line 25
    .line 26
    sget-object v3, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 27
    .line 28
    const-string v4, "uimode"

    .line 29
    .line 30
    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    check-cast v3, Landroid/app/UiModeManager;

    .line 35
    .line 36
    invoke-virtual {v3}, Landroid/app/UiModeManager;->getContrast()F

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    goto :goto_1

    .line 41
    :cond_1
    const/4 v3, 0x0

    .line 42
    :goto_1
    if-nez v0, :cond_3

    .line 43
    .line 44
    const/high16 v0, 0x3f800000    # 1.0f

    .line 45
    .line 46
    cmpl-float v0, v3, v0

    .line 47
    .line 48
    if-nez v0, :cond_2

    .line 49
    .line 50
    goto :goto_2

    .line 51
    :cond_2
    return v2

    .line 52
    :cond_3
    :goto_2
    return v1
.end method

.method private static prefersReducedMotion()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "animator_duration_scale"

    .line 8
    .line 9
    const/high16 v2, 0x3f800000    # 1.0f

    .line 10
    .line 11
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    const/4 v1, 0x0

    .line 16
    cmpl-float v0, v0, v1

    .line 17
    .line 18
    if-nez v0, :cond_0

    .line 19
    .line 20
    const/4 v0, 0x1

    .line 21
    return v0

    .line 22
    :cond_0
    const/4 v0, 0x0

    .line 23
    return v0
.end method


# virtual methods
.method public final declared-synchronized a(Landroid/content/Context;)V
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->a:Z

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    const-string p1, "SystemStateListener"

    .line 7
    .line 8
    const-string v0, "Already initialized!"

    .line 9
    .line 10
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    .line 12
    .line 13
    monitor-exit p0

    .line 14
    return-void

    .line 15
    :catchall_0
    move-exception p1

    .line 16
    goto/16 :goto_0

    .line 17
    .line 18
    :cond_0
    :try_start_1
    const-string v0, "input"

    .line 19
    .line 20
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Landroid/hardware/input/InputManager;

    .line 25
    .line 26
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->c:Landroid/hardware/input/InputManager;

    .line 27
    .line 28
    sget-object v1, Lorg/mozilla/gecko/GeckoSystemStateListener;->i:Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 29
    .line 30
    sget-object v2, Lux0;->b:Landroid/os/Handler;

    .line 31
    .line 32
    invoke-virtual {v0, v1, v2}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 33
    .line 34
    .line 35
    sput-object p1, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 36
    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    const-string v1, "animator_duration_scale"

    .line 42
    .line 43
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    new-instance v2, Ljz;

    .line 48
    .line 49
    new-instance v3, Landroid/os/Handler;

    .line 50
    .line 51
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 56
    .line 57
    .line 58
    invoke-direct {v2, v3}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 59
    .line 60
    .line 61
    iput-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->b:Ljz;

    .line 62
    .line 63
    const/4 v3, 0x0

    .line 64
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 65
    .line 66
    .line 67
    const-string v1, "accessibility_display_inversion_enabled"

    .line 68
    .line 69
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->b:Ljz;

    .line 74
    .line 75
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 76
    .line 77
    .line 78
    const-string v1, "high_text_contrast_enabled"

    .line 79
    .line 80
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->b:Ljz;

    .line 85
    .line 86
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 87
    .line 88
    .line 89
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 90
    .line 91
    const/16 v1, 0x22

    .line 92
    .line 93
    if-lt v0, v1, :cond_1

    .line 94
    .line 95
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 96
    .line 97
    const-string v1, "uimode"

    .line 98
    .line 99
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    check-cast v0, Landroid/app/UiModeManager;

    .line 104
    .line 105
    new-instance v1, Lkz;

    .line 106
    .line 107
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 108
    .line 109
    .line 110
    iput-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->h:Lkz;

    .line 111
    .line 112
    sget-object v1, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 113
    .line 114
    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->h:Lkz;

    .line 119
    .line 120
    invoke-virtual {v0, v1, v2}, Landroid/app/UiModeManager;->addContrastChangeListener(Ljava/util/concurrent/Executor;Landroid/app/UiModeManager$ContrastChangeListener;)V

    .line 121
    .line 122
    .line 123
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/h;

    .line 124
    .line 125
    invoke-direct {v0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 126
    .line 127
    .line 128
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->e:Lorg/mozilla/gecko/h;

    .line 129
    .line 130
    new-instance v0, Landroid/content/IntentFilter;

    .line 131
    .line 132
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 133
    .line 134
    .line 135
    const-string v1, "android.intent.action.LOCALE_CHANGED"

    .line 136
    .line 137
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    .line 141
    .line 142
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->e:Lorg/mozilla/gecko/h;

    .line 146
    .line 147
    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 148
    .line 149
    .line 150
    sget-object p1, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 151
    .line 152
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    .line 161
    .line 162
    and-int/lit8 p1, p1, 0x30

    .line 163
    .line 164
    const/16 v0, 0x20

    .line 165
    .line 166
    const/4 v1, 0x1

    .line 167
    if-ne p1, v0, :cond_2

    .line 168
    .line 169
    move v3, v1

    .line 170
    :cond_2
    iput-boolean v3, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->d:Z

    .line 171
    .line 172
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->b()I

    .line 173
    .line 174
    .line 175
    move-result p1

    .line 176
    iput p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->f:I

    .line 177
    .line 178
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->c()I

    .line 179
    .line 180
    .line 181
    move-result p1

    .line 182
    iput p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->g:I

    .line 183
    .line 184
    iput-boolean v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->a:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 185
    .line 186
    monitor-exit p0

    .line 187
    return-void

    .line 188
    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 189
    throw p1
.end method

.method public final declared-synchronized c()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->a:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    const-string v0, "SystemStateListener"

    .line 7
    .line 8
    const-string v1, "Already shut down!"

    .line 9
    .line 10
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    .line 12
    .line 13
    monitor-exit p0

    .line 14
    return-void

    .line 15
    :catchall_0
    move-exception v0

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->c:Landroid/hardware/input/InputManager;

    .line 18
    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    const-string v0, "SystemStateListener"

    .line 22
    .line 23
    const-string v1, "mInputManager should be valid!"

    .line 24
    .line 25
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    .line 27
    .line 28
    monitor-exit p0

    .line 29
    return-void

    .line 30
    :cond_1
    :try_start_2
    sget-object v1, Lorg/mozilla/gecko/GeckoSystemStateListener;->i:Lorg/mozilla/gecko/GeckoSystemStateListener;

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    .line 33
    .line 34
    .line 35
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 36
    .line 37
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->b:Ljz;

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 44
    .line 45
    .line 46
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 47
    .line 48
    const/16 v1, 0x22

    .line 49
    .line 50
    if-lt v0, v1, :cond_2

    .line 51
    .line 52
    sget-object v0, Lorg/mozilla/gecko/GeckoSystemStateListener;->j:Landroid/content/Context;

    .line 53
    .line 54
    const-string v1, "uimode"

    .line 55
    .line 56
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    check-cast v0, Landroid/app/UiModeManager;

    .line 61
    .line 62
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->h:Lkz;

    .line 63
    .line 64
    invoke-virtual {v0, v1}, Landroid/app/UiModeManager;->removeContrastChangeListener(Landroid/app/UiModeManager$ContrastChangeListener;)V

    .line 65
    .line 66
    .line 67
    :cond_2
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->e:Lorg/mozilla/gecko/h;

    .line 72
    .line 73
    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 74
    .line 75
    .line 76
    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->a:Z

    .line 78
    .line 79
    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->c:Landroid/hardware/input/InputManager;

    .line 81
    .line 82
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->b:Ljz;

    .line 83
    .line 84
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->e:Lorg/mozilla/gecko/h;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 85
    .line 86
    monitor-exit p0

    .line 87
    return-void

    .line 88
    :goto_0
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 89
    throw v0
.end method

.method public final onInputDeviceAdded(I)V
    .locals 2

    .line 1
    invoke-static {p1}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_1

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/view/InputDevice;->getSources()I

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    and-int/lit8 p1, p1, 0x1e

    .line 12
    .line 13
    if-eqz p1, :cond_1

    .line 14
    .line 15
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->b()I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->c()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    iget v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->f:I

    .line 24
    .line 25
    if-ne v1, p1, :cond_0

    .line 26
    .line 27
    iget v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->g:I

    .line 28
    .line 29
    if-ne v1, v0, :cond_0

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    iput p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->f:I

    .line 33
    .line 34
    iput v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->g:I

    .line 35
    .line 36
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->b()V

    .line 37
    .line 38
    .line 39
    :cond_1
    :goto_0
    return-void
.end method

.method public final onInputDeviceChanged(I)V
    .locals 2

    .line 1
    invoke-static {p1}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_1

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/view/InputDevice;->getSources()I

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    and-int/lit8 p1, p1, 0x1e

    .line 12
    .line 13
    if-eqz p1, :cond_1

    .line 14
    .line 15
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->b()I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->c()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    iget v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->f:I

    .line 24
    .line 25
    if-ne v1, p1, :cond_0

    .line 26
    .line 27
    iget v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->g:I

    .line 28
    .line 29
    if-ne v1, v0, :cond_0

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    iput p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->f:I

    .line 33
    .line 34
    iput v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->g:I

    .line 35
    .line 36
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->b()V

    .line 37
    .line 38
    .line 39
    :cond_1
    :goto_0
    return-void
.end method

.method public final onInputDeviceRemoved(I)V
    .locals 2

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->b()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->c()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->f:I

    .line 10
    .line 11
    if-ne v1, p1, :cond_0

    .line 12
    .line 13
    iget v1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->g:I

    .line 14
    .line 15
    if-ne v1, v0, :cond_0

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    iput p1, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->f:I

    .line 19
    .line 20
    iput v0, p0, Lorg/mozilla/gecko/GeckoSystemStateListener;->g:I

    .line 21
    .line 22
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->b()V

    .line 23
    .line 24
    .line 25
    return-void
.end method
