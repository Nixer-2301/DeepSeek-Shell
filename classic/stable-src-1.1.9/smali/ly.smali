.class public final Lly;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final o:Ljava/util/UUID;

.field public static final p:Ljava/nio/charset/Charset;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/util/UUID;

.field public c:Landroid/os/Handler;

.field public d:Lky;

.field public e:Landroid/os/HandlerThread;

.field public f:Ljava/nio/ByteBuffer;

.field public g:I

.field public h:Ljava/util/HashSet;

.field public i:Ljava/util/HashMap;

.field public j:Ljava/util/ArrayDeque;

.field public k:Lv6;

.field public l:Lor1;

.field public m:Landroid/media/MediaCrypto;

.field public n:Landroid/media/MediaDrm;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Ljava/util/UUID;

    .line 2
    .line 3
    const-wide v1, -0x121074568629b532L    # -3.563403477674908E221

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    const-wide v3, -0x5c37d8232ae2de13L

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/UUID;-><init>(JJ)V

    .line 14
    .line 15
    .line 16
    sput-object v0, Lly;->o:Ljava/util/UUID;

    .line 17
    .line 18
    const-string v0, "UTF-8"

    .line 19
    .line 20
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    sput-object v0, Lly;->p:Ljava/nio/charset/Charset;

    .line 25
    .line 26
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-class v0, Lly;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iput-object v0, p0, Lly;->a:Ljava/lang/String;

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lly;->g:I

    .line 14
    .line 15
    new-instance v0, Ljava/util/HashSet;

    .line 16
    .line 17
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Lly;->h:Ljava/util/HashSet;

    .line 21
    .line 22
    new-instance v0, Ljava/util/HashMap;

    .line 23
    .line 24
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Lly;->i:Ljava/util/HashMap;

    .line 28
    .line 29
    new-instance v0, Ljava/util/ArrayDeque;

    .line 30
    .line 31
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object v0, p0, Lly;->j:Ljava/util/ArrayDeque;

    .line 35
    .line 36
    const-string v0, "com.widevine.alpha"

    .line 37
    .line 38
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    sget-object v0, Lly;->o:Ljava/util/UUID;

    .line 43
    .line 44
    if-eqz p1, :cond_0

    .line 45
    .line 46
    move-object p1, v0

    .line 47
    goto :goto_0

    .line 48
    :cond_0
    new-instance p1, Ljava/util/UUID;

    .line 49
    .line 50
    const-wide/16 v1, 0x0

    .line 51
    .line 52
    invoke-direct {p1, v1, v2, v1, v2}, Ljava/util/UUID;-><init>(JJ)V

    .line 53
    .line 54
    .line 55
    :goto_0
    iput-object p1, p0, Lly;->b:Ljava/util/UUID;

    .line 56
    .line 57
    const/4 v1, 0x0

    .line 58
    iput-object v1, p0, Lly;->f:Ljava/nio/ByteBuffer;

    .line 59
    .line 60
    new-instance v2, Landroid/media/MediaDrm;

    .line 61
    .line 62
    invoke-direct {v2, p1}, Landroid/media/MediaDrm;-><init>(Ljava/util/UUID;)V

    .line 63
    .line 64
    .line 65
    iput-object v2, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 66
    .line 67
    const-string v3, "securityLevel"

    .line 68
    .line 69
    const-string v4, "L3"

    .line 70
    .line 71
    invoke-virtual {v2, v3, v4}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p1, v0}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result p1

    .line 78
    if-eqz p1, :cond_1

    .line 79
    .line 80
    iget-object p1, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 81
    .line 82
    const-string v0, "privacyMode"

    .line 83
    .line 84
    const-string v2, "enable"

    .line 85
    .line 86
    invoke-virtual {p1, v0, v2}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    iget-object p1, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 90
    .line 91
    const-string v0, "sessionSharing"

    .line 92
    .line 93
    invoke-virtual {p1, v0, v2}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    :cond_1
    iget-object p1, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 97
    .line 98
    new-instance v0, Liy;

    .line 99
    .line 100
    invoke-direct {v0, p0}, Liy;-><init>(Lly;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {p1, v0}, Landroid/media/MediaDrm;->setOnEventListener(Landroid/media/MediaDrm$OnEventListener;)V

    .line 104
    .line 105
    .line 106
    iget-object p1, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 107
    .line 108
    new-instance v0, Lhy;

    .line 109
    .line 110
    invoke-direct {v0, p0}, Lhy;-><init>(Lly;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {p1, v0, v1}, Landroid/media/MediaDrm;->setOnKeyStatusChangeListener(Landroid/media/MediaDrm$OnKeyStatusChangeListener;Landroid/os/Handler;)V

    .line 114
    .line 115
    .line 116
    :try_start_0
    invoke-virtual {p0}, Lly;->c()Z
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :catch_0
    const p1, 0x7fffffff

    .line 121
    .line 122
    .line 123
    invoke-virtual {p0, p1}, Lly;->i(I)V

    .line 124
    .line 125
    .line 126
    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p2, "MediaDrm instance doesn\'t exist !!"

    .line 6
    .line 7
    invoke-virtual {p0, p1, p2}, Lly;->e(ILjava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    sget-object v0, Lly;->p:Ljava/nio/charset/Charset;

    .line 12
    .line 13
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    iget-object v0, p0, Lly;->h:Ljava/util/HashSet;

    .line 22
    .line 23
    invoke-virtual {v0, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 27
    .line 28
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-virtual {v0, v1}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    iget-object p0, p0, Lly;->l:Lor1;

    .line 40
    .line 41
    if-eqz p0, :cond_1

    .line 42
    .line 43
    invoke-virtual {p0, p1, p2}, Lor1;->onSessionClosed(I[B)V

    .line 44
    .line 45
    .line 46
    :cond_1
    return-void
.end method

.method public final b(IILjava/lang/String;[B)V
    .locals 5

    .line 1
    iget-object v0, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p1, "MediaDrm instance doesn\'t exist !!"

    .line 6
    .line 7
    invoke-virtual {p0, p2, p1}, Lly;->e(ILjava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    iget v0, p0, Lly;->g:I

    .line 12
    .line 13
    if-lez v0, :cond_1

    .line 14
    .line 15
    iget-object v0, p0, Lly;->m:Landroid/media/MediaCrypto;

    .line 16
    .line 17
    if-nez v0, :cond_1

    .line 18
    .line 19
    iget-object p0, p0, Lly;->j:Ljava/util/ArrayDeque;

    .line 20
    .line 21
    new-instance v0, Ljy;

    .line 22
    .line 23
    invoke-direct {v0, p1, p2, p3, p4}, Ljy;-><init>(IILjava/lang/String;[B)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, v0}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_1
    const/4 v0, 0x0

    .line 31
    :try_start_0
    invoke-virtual {p0}, Lly;->c()Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-nez v1, :cond_2

    .line 36
    .line 37
    const-string v1, "MediaCrypto instance is not created !"

    .line 38
    .line 39
    invoke-virtual {p0, p2, v1}, Lly;->e(ILjava/lang/String;)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_2
    invoke-virtual {p0}, Lly;->f()Ljava/nio/ByteBuffer;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    if-nez v0, :cond_3

    .line 48
    .line 49
    const-string v1, "Cannot get a session id from MediaDrm !"

    .line 50
    .line 51
    invoke-virtual {p0, p2, v1}, Lly;->e(ILjava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :cond_3
    invoke-virtual {p0, v0, p4, p3}, Lly;->d(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    if-nez v1, :cond_4

    .line 60
    .line 61
    iget-object v1, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    invoke-virtual {v1, v2}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 68
    .line 69
    .line 70
    const-string v1, "Cannot get a key request from MediaDrm !"

    .line 71
    .line 72
    invoke-virtual {p0, p2, v1}, Lly;->e(ILjava/lang/String;)V

    .line 73
    .line 74
    .line 75
    return-void

    .line 76
    :cond_4
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    invoke-virtual {v1}, Landroid/media/MediaDrm$KeyRequest;->getData()[B

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    iget-object v4, p0, Lly;->l:Lor1;

    .line 85
    .line 86
    if-eqz v4, :cond_5

    .line 87
    .line 88
    invoke-virtual {v4, p1, p2, v2, v3}, Lor1;->onSessionCreated(II[B[B)V

    .line 89
    .line 90
    .line 91
    :cond_5
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    .line 92
    .line 93
    .line 94
    move-result-object v2

    .line 95
    invoke-virtual {v1}, Landroid/media/MediaDrm$KeyRequest;->getData()[B

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    iget-object v3, p0, Lly;->l:Lor1;

    .line 100
    .line 101
    if-eqz v3, :cond_6

    .line 102
    .line 103
    const/4 v4, 0x0

    .line 104
    invoke-virtual {v3, v2, v4, v1}, Lor1;->onSessionMessage([BI[B)V

    .line 105
    .line 106
    .line 107
    :cond_6
    iget-object v1, p0, Lly;->i:Ljava/util/HashMap;

    .line 108
    .line 109
    invoke-virtual {v1, v0, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    iget-object v1, p0, Lly;->h:Ljava/util/HashSet;

    .line 113
    .line 114
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    .line 116
    .line 117
    return-void

    .line 118
    :catch_0
    if-eqz v0, :cond_7

    .line 119
    .line 120
    iget-object v1, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 121
    .line 122
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-virtual {v1, v0}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 127
    .line 128
    .line 129
    :cond_7
    iget-object v0, p0, Lly;->j:Ljava/util/ArrayDeque;

    .line 130
    .line 131
    new-instance v1, Ljy;

    .line 132
    .line 133
    invoke-direct {v1, p1, p2, p3, p4}, Ljy;-><init>(IILjava/lang/String;[B)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    invoke-virtual {p0, p2}, Lly;->i(I)V

    .line 140
    .line 141
    .line 142
    return-void
.end method

.method public final c()Z
    .locals 5

    .line 1
    iget-object v0, p0, Lly;->b:Ljava/util/UUID;

    .line 2
    .line 3
    iget-object v1, p0, Lly;->m:Landroid/media/MediaCrypto;

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    return v2

    .line 9
    :cond_0
    const/4 v1, 0x0

    .line 10
    :try_start_0
    invoke-virtual {p0}, Lly;->f()Ljava/nio/ByteBuffer;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    iput-object v3, p0, Lly;->f:Ljava/nio/ByteBuffer;

    .line 15
    .line 16
    if-nez v3, :cond_1

    .line 17
    .line 18
    return v1

    .line 19
    :cond_1
    invoke-static {v0}, Landroid/media/MediaCrypto;->isCryptoSchemeSupported(Ljava/util/UUID;)Z

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    if-eqz v3, :cond_2

    .line 24
    .line 25
    iget-object v3, p0, Lly;->f:Ljava/nio/ByteBuffer;

    .line 26
    .line 27
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    new-instance v4, Landroid/media/MediaCrypto;

    .line 32
    .line 33
    invoke-direct {v4, v0, v3}, Landroid/media/MediaCrypto;-><init>(Ljava/util/UUID;[B)V

    .line 34
    .line 35
    .line 36
    iput-object v4, p0, Lly;->m:Landroid/media/MediaCrypto;

    .line 37
    .line 38
    iget-object v0, p0, Lly;->h:Ljava/util/HashSet;

    .line 39
    .line 40
    iget-object v3, p0, Lly;->f:Ljava/nio/ByteBuffer;

    .line 41
    .line 42
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/media/MediaCryptoException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    .line 44
    .line 45
    return v2

    .line 46
    :cond_2
    return v1

    .line 47
    :catch_0
    move-exception p0

    .line 48
    throw p0

    .line 49
    :catch_1
    invoke-virtual {p0}, Lly;->g()V

    .line 50
    .line 51
    .line 52
    return v1
.end method

.method public final d(Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;
    .locals 8

    .line 1
    iget v0, p0, Lly;->g:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-lez v0, :cond_0

    .line 5
    .line 6
    return-object v1

    .line 7
    :cond_0
    :try_start_0
    new-instance v7, Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 10
    .line 11
    .line 12
    iget-object v2, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    const/4 v6, 0x1

    .line 19
    move-object v4, p2

    .line 20
    move-object v5, p3

    .line 21
    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaDrm;->getKeyRequest([B[BLjava/lang/String;ILjava/util/HashMap;)Landroid/media/MediaDrm$KeyRequest;

    .line 22
    .line 23
    .line 24
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 25
    return-object p0

    .line 26
    :catch_0
    move-exception v0

    .line 27
    move-object p1, v0

    .line 28
    iget-object p0, p0, Lly;->a:Ljava/lang/String;

    .line 29
    .line 30
    const-string p2, "Got exception during MediaDrm.getKeyRequest"

    .line 31
    .line 32
    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 33
    .line 34
    .line 35
    return-object v1
.end method

.method public final e(ILjava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lly;->l:Lor1;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lor1;->onRejectPromise(ILjava/lang/String;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public final f()Ljava/nio/ByteBuffer;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    iget-object v1, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 3
    .line 4
    invoke-virtual {v1}, Landroid/media/MediaDrm;->openSession()[B

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, [B

    .line 13
    .line 14
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 15
    .line 16
    .line 17
    move-result-object p0
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/media/MediaDrmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    return-object p0

    .line 19
    :catch_0
    invoke-virtual {p0}, Lly;->g()V

    .line 20
    .line 21
    .line 22
    return-object v0

    .line 23
    :catch_1
    invoke-virtual {p0}, Lly;->g()V

    .line 24
    .line 25
    .line 26
    return-object v0

    .line 27
    :catch_2
    move-exception p0

    .line 28
    throw p0
.end method

.method public final g()V
    .locals 4

    .line 1
    iget-object v0, p0, Lly;->d:Lky;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    const/4 v2, 0x1

    .line 7
    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 8
    .line 9
    .line 10
    iput-object v1, p0, Lly;->d:Lky;

    .line 11
    .line 12
    :cond_0
    iget v0, p0, Lly;->g:I

    .line 13
    .line 14
    if-lez v0, :cond_1

    .line 15
    .line 16
    const-string v2, "Releasing ... reject provisioning session."

    .line 17
    .line 18
    invoke-virtual {p0, v0, v2}, Lly;->e(ILjava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lly;->g:I

    .line 23
    .line 24
    :cond_1
    iget-object v0, p0, Lly;->k:Lv6;

    .line 25
    .line 26
    if-eqz v0, :cond_2

    .line 27
    .line 28
    iput-object v1, p0, Lly;->k:Lv6;

    .line 29
    .line 30
    :cond_2
    :goto_0
    iget-object v0, p0, Lly;->j:Ljava/util/ArrayDeque;

    .line 31
    .line 32
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-nez v0, :cond_3

    .line 37
    .line 38
    iget-object v0, p0, Lly;->j:Ljava/util/ArrayDeque;

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    check-cast v0, Ljy;

    .line 45
    .line 46
    if-eqz v0, :cond_2

    .line 47
    .line 48
    iget v0, v0, Ljy;->b:I

    .line 49
    .line 50
    const-string v2, "Releasing ... reject all pending sessions."

    .line 51
    .line 52
    invoke-virtual {p0, v0, v2}, Lly;->e(ILjava/lang/String;)V

    .line 53
    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_3
    iput-object v1, p0, Lly;->j:Ljava/util/ArrayDeque;

    .line 57
    .line 58
    iget-object v0, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 59
    .line 60
    if-eqz v0, :cond_5

    .line 61
    .line 62
    iget-object v0, p0, Lly;->h:Ljava/util/HashSet;

    .line 63
    .line 64
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    if-eqz v2, :cond_4

    .line 73
    .line 74
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v2

    .line 78
    check-cast v2, Ljava/nio/ByteBuffer;

    .line 79
    .line 80
    iget-object v3, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 81
    .line 82
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    invoke-virtual {v3, v2}, Landroid/media/MediaDrm;->closeSession([B)V

    .line 87
    .line 88
    .line 89
    goto :goto_1

    .line 90
    :cond_4
    iget-object v0, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 91
    .line 92
    invoke-virtual {v0}, Landroid/media/MediaDrm;->release()V

    .line 93
    .line 94
    .line 95
    iput-object v1, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 96
    .line 97
    :cond_5
    iget-object v0, p0, Lly;->h:Ljava/util/HashSet;

    .line 98
    .line 99
    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 100
    .line 101
    .line 102
    iput-object v1, p0, Lly;->h:Ljava/util/HashSet;

    .line 103
    .line 104
    iget-object v0, p0, Lly;->i:Ljava/util/HashMap;

    .line 105
    .line 106
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 107
    .line 108
    .line 109
    iput-object v1, p0, Lly;->i:Ljava/util/HashMap;

    .line 110
    .line 111
    iput-object v1, p0, Lly;->f:Ljava/nio/ByteBuffer;

    .line 112
    .line 113
    iget-object v0, p0, Lly;->m:Landroid/media/MediaCrypto;

    .line 114
    .line 115
    if-eqz v0, :cond_6

    .line 116
    .line 117
    invoke-virtual {v0}, Landroid/media/MediaCrypto;->release()V

    .line 118
    .line 119
    .line 120
    iput-object v1, p0, Lly;->m:Landroid/media/MediaCrypto;

    .line 121
    .line 122
    :cond_6
    iget-object v0, p0, Lly;->e:Landroid/os/HandlerThread;

    .line 123
    .line 124
    if-eqz v0, :cond_7

    .line 125
    .line 126
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 127
    .line 128
    .line 129
    iput-object v1, p0, Lly;->e:Landroid/os/HandlerThread;

    .line 130
    .line 131
    :cond_7
    iput-object v1, p0, Lly;->c:Landroid/os/Handler;

    .line 132
    .line 133
    return-void
.end method

.method public final h(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    :try_start_0
    const-string v1, "origin"

    .line 6
    .line 7
    invoke-virtual {v0, v1, p1}, Landroid/media/MediaDrm;->setPropertyString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :catch_0
    move-exception p1

    .line 12
    new-instance v0, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    const-string v1, "Failed to set origin ID property: "

    .line 15
    .line 16
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    iget-object p0, p0, Lly;->a:Ljava/lang/String;

    .line 31
    .line 32
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_0
    const-string p0, "MediaDrm instance doesn\'t exist !!"

    .line 37
    .line 38
    invoke-static {p0}, Loy;->i(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public final i(I)V
    .locals 4

    .line 1
    iget v0, p0, Lly;->g:I

    .line 2
    .line 3
    if-lez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x0

    .line 7
    :try_start_0
    iput p1, p0, Lly;->g:I

    .line 8
    .line 9
    iget-object v1, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 10
    .line 11
    invoke-virtual {v1}, Landroid/media/MediaDrm;->getProvisionRequest()Landroid/media/MediaDrm$ProvisionRequest;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    new-instance v2, Lky;

    .line 16
    .line 17
    invoke-virtual {v1}, Landroid/media/MediaDrm$ProvisionRequest;->getDefaultUrl()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    invoke-virtual {v1}, Landroid/media/MediaDrm$ProvisionRequest;->getData()[B

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-direct {v2, p0, p1, v3, v1}, Lky;-><init>(Lly;ILjava/lang/String;[B)V

    .line 26
    .line 27
    .line 28
    iput-object v2, p0, Lly;->d:Lky;

    .line 29
    .line 30
    new-array v1, v0, [Ljava/lang/Void;

    .line 31
    .line 32
    invoke-virtual {v2, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :catch_0
    const-string v1, "Exception happened in startProvisioning !"

    .line 37
    .line 38
    invoke-virtual {p0, p1, v1}, Lly;->e(ILjava/lang/String;)V

    .line 39
    .line 40
    .line 41
    iput v0, p0, Lly;->g:I

    .line 42
    .line 43
    return-void
.end method

.method public final j(ILjava/lang/String;[B)V
    .locals 2

    .line 1
    iget-object v0, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string p2, "MediaDrm instance doesn\'t exist !!"

    .line 6
    .line 7
    invoke-virtual {p0, p1, p2}, Lly;->e(ILjava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    sget-object v0, Lly;->p:Ljava/nio/charset/Charset;

    .line 12
    .line 13
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    iget-object v0, p0, Lly;->f:Ljava/nio/ByteBuffer;

    .line 22
    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    if-nez p2, :cond_2

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_2
    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-nez v0, :cond_5

    .line 34
    .line 35
    iget-object v0, p0, Lly;->h:Ljava/util/HashSet;

    .line 36
    .line 37
    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-eqz v0, :cond_5

    .line 42
    .line 43
    :try_start_0
    iget-object v0, p0, Lly;->n:Landroid/media/MediaDrm;

    .line 44
    .line 45
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-virtual {v0, v1, p3}, Landroid/media/MediaDrm;->provideKeyResponse([B[B)[B

    .line 50
    .line 51
    .line 52
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    .line 53
    .line 54
    .line 55
    move-result-object p3

    .line 56
    iget-object v0, p0, Lly;->l:Lor1;

    .line 57
    .line 58
    if-eqz v0, :cond_3

    .line 59
    .line 60
    invoke-virtual {v0, p1, p3}, Lor1;->onSessionUpdated(I[B)V
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/media/DeniedByServerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    .line 62
    .line 63
    :cond_3
    return-void

    .line 64
    :catch_0
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    iget-object p3, p0, Lly;->l:Lor1;

    .line 69
    .line 70
    const-string v0, "Got exception during updateSession."

    .line 71
    .line 72
    if-eqz p3, :cond_4

    .line 73
    .line 74
    invoke-virtual {p3, p2, v0}, Lor1;->onSessionError([BLjava/lang/String;)V

    .line 75
    .line 76
    .line 77
    :cond_4
    invoke-virtual {p0, p1, v0}, Lly;->e(ILjava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p0}, Lly;->g()V

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :cond_5
    :goto_0
    const-string p2, "Invalid session during updateSession."

    .line 85
    .line 86
    invoke-virtual {p0, p1, p2}, Lly;->e(ILjava/lang/String;)V

    .line 87
    .line 88
    .line 89
    return-void
.end method
