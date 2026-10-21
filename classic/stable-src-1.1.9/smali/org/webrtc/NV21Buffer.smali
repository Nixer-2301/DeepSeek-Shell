.class public Lorg/webrtc/NV21Buffer;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/webrtc/VideoFrame$Buffer;


# instance fields
.field public final a:[B

.field public final b:I

.field public final c:I

.field public final d:Lm5;


# direct methods
.method public constructor <init>([BIILse;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/webrtc/NV21Buffer;->a:[B

    .line 5
    .line 6
    iput p2, p0, Lorg/webrtc/NV21Buffer;->b:I

    .line 7
    .line 8
    iput p3, p0, Lorg/webrtc/NV21Buffer;->c:I

    .line 9
    .line 10
    new-instance p1, Lm5;

    .line 11
    .line 12
    invoke-direct {p1, p4}, Lm5;-><init>(Ljava/lang/Runnable;)V

    .line 13
    .line 14
    .line 15
    iput-object p1, p0, Lorg/webrtc/NV21Buffer;->d:Lm5;

    .line 16
    .line 17
    return-void
.end method

.method private static native nativeCropAndScale(IIIIII[BIILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;I)V
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/webrtc/NV21Buffer;->d:Lm5;

    .line 2
    .line 3
    invoke-virtual {p0}, Lm5;->v()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final b()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/webrtc/NV21Buffer;->c:I

    .line 2
    .line 3
    return p0
.end method

.method public final c()Lorg/webrtc/JavaI420Buffer;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v3, v0, Lorg/webrtc/NV21Buffer;->c:I

    .line 4
    .line 5
    add-int/lit8 v1, v3, 0x1

    .line 6
    .line 7
    div-int/lit8 v1, v1, 0x2

    .line 8
    .line 9
    iget v2, v0, Lorg/webrtc/NV21Buffer;->b:I

    .line 10
    .line 11
    add-int/lit8 v4, v2, 0x1

    .line 12
    .line 13
    div-int/lit8 v7, v4, 0x2

    .line 14
    .line 15
    mul-int v4, v2, v3

    .line 16
    .line 17
    mul-int v5, v7, v1

    .line 18
    .line 19
    add-int v6, v4, v5

    .line 20
    .line 21
    mul-int/lit8 v8, v7, 0x2

    .line 22
    .line 23
    mul-int/2addr v8, v1

    .line 24
    add-int/2addr v8, v4

    .line 25
    invoke-static {v8}, Lorg/webrtc/JniCommon;->nativeAllocateByteBuffer(I)Ljava/nio/ByteBuffer;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    const/4 v8, 0x0

    .line 30
    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 37
    .line 38
    .line 39
    move-result-object v9

    .line 40
    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 51
    .line 52
    .line 53
    add-int/2addr v6, v5

    .line 54
    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 58
    .line 59
    .line 60
    move-result-object v5

    .line 61
    new-instance v6, Lorg/webrtc/JavaI420Buffer;

    .line 62
    .line 63
    new-instance v10, Lz50;

    .line 64
    .line 65
    invoke-direct {v10, v1, v8}, Lz50;-><init>(Ljava/nio/ByteBuffer;I)V

    .line 66
    .line 67
    .line 68
    move-object v8, v5

    .line 69
    move v5, v2

    .line 70
    move-object v1, v6

    .line 71
    move-object v6, v4

    .line 72
    move-object v4, v9

    .line 73
    move v9, v7

    .line 74
    invoke-direct/range {v1 .. v10}, Lorg/webrtc/JavaI420Buffer;-><init>(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)V

    .line 75
    .line 76
    .line 77
    move-object v15, v1

    .line 78
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 79
    .line 80
    .line 81
    move-result-object v9

    .line 82
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 83
    .line 84
    .line 85
    move-result-object v11

    .line 86
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    .line 87
    .line 88
    .line 89
    move-result-object v13

    .line 90
    const/4 v1, 0x0

    .line 91
    move v4, v1

    .line 92
    iget-object v6, v0, Lorg/webrtc/NV21Buffer;->a:[B

    .line 93
    .line 94
    move v12, v7

    .line 95
    iget v7, v0, Lorg/webrtc/NV21Buffer;->b:I

    .line 96
    .line 97
    iget v8, v0, Lorg/webrtc/NV21Buffer;->c:I

    .line 98
    .line 99
    move v0, v4

    .line 100
    move v4, v2

    .line 101
    move v5, v3

    .line 102
    move v10, v2

    .line 103
    move v14, v12

    .line 104
    invoke-static/range {v0 .. v14}, Lorg/webrtc/NV21Buffer;->nativeCropAndScale(IIIIII[BIILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;I)V

    .line 105
    .line 106
    .line 107
    return-object v15
.end method

.method public final d()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/webrtc/NV21Buffer;->b:I

    .line 2
    .line 3
    return p0
.end method
