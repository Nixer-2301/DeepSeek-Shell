.class public final Lg8;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Laa;

.field public final c:Landroid/os/Handler;

.field public final d:Le8;

.field public final e:Lb5;

.field public final f:Lf8;

.field public g:Lot0;

.field public h:Ld8;

.field public i:Landroid/media/AudioDeviceInfo;

.field public j:Lz7;

.field public k:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Laa;Lz7;Landroid/media/AudioDeviceInfo;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    iput-object p1, p0, Lg8;->a:Landroid/content/Context;

    .line 9
    .line 10
    iput-object p2, p0, Lg8;->b:Laa;

    .line 11
    .line 12
    iput-object p3, p0, Lg8;->j:Lz7;

    .line 13
    .line 14
    iput-object p4, p0, Lg8;->i:Landroid/media/AudioDeviceInfo;

    .line 15
    .line 16
    invoke-static {}, Lb11;->u()Landroid/os/Looper;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    new-instance p3, Landroid/os/Handler;

    .line 21
    .line 22
    const/4 p4, 0x0

    .line 23
    invoke-direct {p3, p2, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    .line 24
    .line 25
    .line 26
    iput-object p3, p0, Lg8;->c:Landroid/os/Handler;

    .line 27
    .line 28
    new-instance p2, Le8;

    .line 29
    .line 30
    invoke-direct {p2, p0}, Le8;-><init>(Lg8;)V

    .line 31
    .line 32
    .line 33
    iput-object p2, p0, Lg8;->d:Le8;

    .line 34
    .line 35
    new-instance p2, Lb5;

    .line 36
    .line 37
    const/4 v0, 0x1

    .line 38
    invoke-direct {p2, p0, v0}, Lb5;-><init>(Ljava/lang/Object;I)V

    .line 39
    .line 40
    .line 41
    iput-object p2, p0, Lg8;->e:Lb5;

    .line 42
    .line 43
    sget-object p2, Ld8;->e:Lzn0;

    .line 44
    .line 45
    sget-object p2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 46
    .line 47
    const-string v0, "Amazon"

    .line 48
    .line 49
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-nez v0, :cond_1

    .line 54
    .line 55
    const-string v0, "Xiaomi"

    .line 56
    .line 57
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result p2

    .line 61
    if-eqz p2, :cond_0

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_0
    move-object p2, p4

    .line 65
    goto :goto_1

    .line 66
    :cond_1
    :goto_0
    const-string p2, "external_surround_sound_enabled"

    .line 67
    .line 68
    invoke-static {p2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    :goto_1
    if-eqz p2, :cond_2

    .line 73
    .line 74
    new-instance p4, Lf8;

    .line 75
    .line 76
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    invoke-direct {p4, p0, p3, p1, p2}, Lf8;-><init>(Lg8;Landroid/os/Handler;Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 81
    .line 82
    .line 83
    :cond_2
    iput-object p4, p0, Lg8;->f:Lf8;

    .line 84
    .line 85
    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x20

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lg8;->g:Lot0;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0}, Lot0;->b()Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_0
    sget-object p0, Lv40;->j:Ls40;

    .line 17
    .line 18
    sget-object p0, Lzn0;->m:Lzn0;

    .line 19
    .line 20
    return-object p0
.end method

.method public final b(Ld8;)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lg8;->k:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lg8;->h:Ld8;

    .line 6
    .line 7
    invoke-virtual {p1, v0}, Ld8;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    iput-object p1, p0, Lg8;->h:Ld8;

    .line 14
    .line 15
    iget-object p0, p0, Lg8;->b:Laa;

    .line 16
    .line 17
    iget-object p0, p0, Laa;->j:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p0, Lda;

    .line 20
    .line 21
    invoke-virtual {p0}, Lda;->f()V

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lda;->h:Ld8;

    .line 25
    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Ld8;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-nez v0, :cond_0

    .line 33
    .line 34
    iput-object p1, p0, Lda;->h:Ld8;

    .line 35
    .line 36
    iget-object p0, p0, Lda;->f:Lf80;

    .line 37
    .line 38
    if-eqz p0, :cond_0

    .line 39
    .line 40
    new-instance p1, Lw9;

    .line 41
    .line 42
    const/4 v0, 0x2

    .line 43
    invoke-direct {p1, v0}, Lw9;-><init>(I)V

    .line 44
    .line 45
    .line 46
    const/4 v0, -0x1

    .line 47
    invoke-virtual {p0, v0, p1}, Lf80;->e(ILc80;)V

    .line 48
    .line 49
    .line 50
    :cond_0
    return-void
.end method

.method public final c()V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lg8;->a()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lg8;->j:Lz7;

    .line 6
    .line 7
    iget-object v2, p0, Lg8;->i:Landroid/media/AudioDeviceInfo;

    .line 8
    .line 9
    sget-object v3, Ld8;->e:Lzn0;

    .line 10
    .line 11
    new-instance v3, Landroid/content/IntentFilter;

    .line 12
    .line 13
    const-string v4, "android.media.action.HDMI_AUDIO_PLUG"

    .line 14
    .line 15
    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    iget-object v4, p0, Lg8;->a:Landroid/content/Context;

    .line 19
    .line 20
    const/4 v5, 0x0

    .line 21
    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    invoke-static {v4, v3, v1, v2, v0}, Ld8;->b(Landroid/content/Context;Landroid/content/Intent;Lz7;Landroid/media/AudioDeviceInfo;Ljava/util/List;)Ld8;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {p0, v0}, Lg8;->b(Ld8;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method
