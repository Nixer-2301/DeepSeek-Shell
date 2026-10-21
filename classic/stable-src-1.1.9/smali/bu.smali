.class public final Lbu;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final A:I

.field public static final B:Z


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lrw0;

.field public c:Lrv0;

.field public final d:Ll8;

.field public e:Lrv0;

.field public f:Lrv0;

.field public g:Lrv0;

.field public final h:Landroid/os/Looper;

.field public final i:I

.field public final j:Lz7;

.field public final k:I

.field public final l:Z

.field public final m:Lxr0;

.field public final n:Lir0;

.field public final o:Lsn;

.field public final p:J

.field public final q:J

.field public final r:I

.field public final s:I

.field public final t:I

.field public final u:I

.field public final v:Z

.field public w:Z

.field public final x:Ljava/lang/String;

.field public final y:Z

.field public final z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Lb11;->a:Ljava/lang/String;

    .line 2
    .line 3
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 4
    .line 5
    invoke-static {v0}, Lpw1;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "emulator"

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-nez v1, :cond_1

    .line 16
    .line 17
    const-string v1, "emu64a"

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-nez v1, :cond_1

    .line 24
    .line 25
    const-string v1, "emu64x"

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-nez v1, :cond_1

    .line 32
    .line 33
    const-string v1, "generic"

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-nez v1, :cond_1

    .line 40
    .line 41
    const-string v1, "vsoc"

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-eqz v0, :cond_0

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_0
    const/16 v0, 0x2710

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_1
    :goto_0
    const/16 v0, 0x7530

    .line 54
    .line 55
    :goto_1
    sput v0, Lbu;->A:I

    .line 56
    .line 57
    const/4 v0, 0x1

    .line 58
    sput-boolean v0, Lbu;->B:Z

    .line 59
    .line 60
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8

    .line 1
    new-instance v0, Ll8;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p1, v1}, Ll8;-><init>(Landroid/content/Context;I)V

    .line 5
    .line 6
    .line 7
    new-instance v2, Ll8;

    .line 8
    .line 9
    const/4 v3, 0x2

    .line 10
    invoke-direct {v2, p1, v3}, Ll8;-><init>(Landroid/content/Context;I)V

    .line 11
    .line 12
    .line 13
    new-instance v4, Ll8;

    .line 14
    .line 15
    const/4 v5, 0x3

    .line 16
    invoke-direct {v4, p1, v5}, Ll8;-><init>(Landroid/content/Context;I)V

    .line 17
    .line 18
    .line 19
    new-instance v5, Lba;

    .line 20
    .line 21
    invoke-direct {v5, v3}, Lba;-><init>(I)V

    .line 22
    .line 23
    .line 24
    new-instance v3, Ll8;

    .line 25
    .line 26
    const/4 v6, 0x4

    .line 27
    invoke-direct {v3, p1, v6}, Ll8;-><init>(Landroid/content/Context;I)V

    .line 28
    .line 29
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    iput-object p1, p0, Lbu;->a:Landroid/content/Context;

    .line 37
    .line 38
    iput-object v0, p0, Lbu;->c:Lrv0;

    .line 39
    .line 40
    iput-object v2, p0, Lbu;->d:Ll8;

    .line 41
    .line 42
    iput-object v4, p0, Lbu;->e:Lrv0;

    .line 43
    .line 44
    iput-object v5, p0, Lbu;->f:Lrv0;

    .line 45
    .line 46
    iput-object v3, p0, Lbu;->g:Lrv0;

    .line 47
    .line 48
    invoke-static {}, Lb11;->u()Landroid/os/Looper;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    iput-object p1, p0, Lbu;->h:Landroid/os/Looper;

    .line 53
    .line 54
    sget-object p1, Lz7;->b:Lz7;

    .line 55
    .line 56
    iput-object p1, p0, Lbu;->j:Lz7;

    .line 57
    .line 58
    iput v1, p0, Lbu;->k:I

    .line 59
    .line 60
    iput-boolean v1, p0, Lbu;->l:Z

    .line 61
    .line 62
    sget-object p1, Lxr0;->d:Lxr0;

    .line 63
    .line 64
    iput-object p1, p0, Lbu;->m:Lxr0;

    .line 65
    .line 66
    sget-object p1, Lir0;->b:Lir0;

    .line 67
    .line 68
    iput-object p1, p0, Lbu;->n:Lir0;

    .line 69
    .line 70
    const-wide/16 v2, 0x14

    .line 71
    .line 72
    invoke-static {v2, v3}, Lb11;->I(J)J

    .line 73
    .line 74
    .line 75
    move-result-wide v2

    .line 76
    const-wide/16 v4, 0x1f4

    .line 77
    .line 78
    invoke-static {v4, v5}, Lb11;->I(J)J

    .line 79
    .line 80
    .line 81
    move-result-wide v6

    .line 82
    new-instance p1, Lsn;

    .line 83
    .line 84
    invoke-direct {p1, v2, v3, v6, v7}, Lsn;-><init>(JJ)V

    .line 85
    .line 86
    .line 87
    iput-object p1, p0, Lbu;->o:Lsn;

    .line 88
    .line 89
    sget-object p1, Lrw0;->a:Lrw0;

    .line 90
    .line 91
    iput-object p1, p0, Lbu;->b:Lrw0;

    .line 92
    .line 93
    iput-wide v4, p0, Lbu;->p:J

    .line 94
    .line 95
    const-wide/16 v2, 0x7d0

    .line 96
    .line 97
    iput-wide v2, p0, Lbu;->q:J

    .line 98
    .line 99
    const p1, 0x927c0

    .line 100
    .line 101
    .line 102
    iput p1, p0, Lbu;->r:I

    .line 103
    .line 104
    const v0, 0x7fffffff

    .line 105
    .line 106
    .line 107
    sget-boolean v2, Lbu;->B:Z

    .line 108
    .line 109
    if-eqz v2, :cond_0

    .line 110
    .line 111
    sget v3, Lbu;->A:I

    .line 112
    .line 113
    goto :goto_0

    .line 114
    :cond_0
    move v3, v0

    .line 115
    :goto_0
    iput v3, p0, Lbu;->s:I

    .line 116
    .line 117
    if-eqz v2, :cond_1

    .line 118
    .line 119
    const v0, 0xea60

    .line 120
    .line 121
    .line 122
    :cond_1
    iput v0, p0, Lbu;->t:I

    .line 123
    .line 124
    iput p1, p0, Lbu;->u:I

    .line 125
    .line 126
    iput-boolean v1, p0, Lbu;->v:Z

    .line 127
    .line 128
    const-string p1, ""

    .line 129
    .line 130
    iput-object p1, p0, Lbu;->x:Ljava/lang/String;

    .line 131
    .line 132
    const/16 p1, -0x3e8

    .line 133
    .line 134
    iput p1, p0, Lbu;->i:I

    .line 135
    .line 136
    new-instance p1, Luf0;

    .line 137
    .line 138
    invoke-direct {p1}, Luf0;-><init>()V

    .line 139
    .line 140
    .line 141
    iput-boolean v1, p0, Lbu;->y:Z

    .line 142
    .line 143
    iput-boolean v1, p0, Lbu;->z:Z

    .line 144
    .line 145
    return-void
.end method
