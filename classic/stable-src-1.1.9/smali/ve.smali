.class public final Lve;
.super Lcf;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final v:Landroid/hardware/camera2/CameraManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lorg/webrtc/videoengine/VideoCaptureAndroid;)V
    .locals 1

    .line 1
    new-instance v0, Lwe;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lwe;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0, p2, p3, v0}, Lcf;-><init>(Ljava/lang/String;Lorg/webrtc/videoengine/VideoCaptureAndroid;Lkf;)V

    .line 7
    .line 8
    .line 9
    const-string p2, "camera"

    .line 10
    .line 11
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    check-cast p1, Landroid/hardware/camera2/CameraManager;

    .line 16
    .line 17
    iput-object p1, p0, Lve;->v:Landroid/hardware/camera2/CameraManager;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final c(Lup0;Ly71;Landroid/content/Context;Lew0;Ljava/lang/String;III)V
    .locals 10

    .line 1
    iget-object v4, p0, Lve;->v:Landroid/hardware/camera2/CameraManager;

    .line 2
    .line 3
    new-instance v0, Laf;

    .line 4
    .line 5
    move-object v1, p1

    .line 6
    move-object v2, p2

    .line 7
    move-object v3, p3

    .line 8
    move-object v5, p4

    .line 9
    move-object v6, p5

    .line 10
    move/from16 v7, p6

    .line 11
    .line 12
    move/from16 v8, p7

    .line 13
    .line 14
    move/from16 v9, p8

    .line 15
    .line 16
    invoke-direct/range {v0 .. v9}, Laf;-><init>(Lup0;Ly71;Landroid/content/Context;Landroid/hardware/camera2/CameraManager;Lew0;Ljava/lang/String;III)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
