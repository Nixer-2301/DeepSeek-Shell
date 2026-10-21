.class public Lcom/google/mlkit/vision/text/bundled/common/BundledTextRecognizerCreator;
.super Lik1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation build Lcom/google/android/gms/common/util/DynamiteApi;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    const-string v0, "com.google.mlkit.vision.text.aidls.ITextRecognizerCreator"

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lqd1;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public newTextRecognizer(Lq30;)Lb81;
    .locals 0

    .line 1
    new-instance p0, Landroid/os/RemoteException;

    .line 2
    .line 3
    const-string p1, "Please use newTextRecognizerWithOptions instead."

    .line 4
    .line 5
    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public bridge synthetic newTextRecognizer(Lq30;)Lgk1;
    .locals 0

    .line 9
    invoke-virtual {p0, p1}, Lcom/google/mlkit/vision/text/bundled/common/BundledTextRecognizerCreator;->newTextRecognizer(Lq30;)Lb81;

    move-result-object p0

    return-object p0
.end method

.method public newTextRecognizerWithOptions(Lq30;Lpk1;)Lb81;
    .locals 6

    .line 1
    invoke-static {p1}, Lzh0;->P(Lq30;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    move-object v1, p0

    .line 6
    check-cast v1, Landroid/content/Context;

    .line 7
    .line 8
    invoke-static {v1}, Lxa2;->f(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    new-instance v0, Lb81;

    .line 12
    .line 13
    iget-object v2, p2, Lpk1;->c:Ljava/lang/String;

    .line 14
    .line 15
    iget-object v3, p2, Lpk1;->k:Ljava/lang/String;

    .line 16
    .line 17
    iget-object v4, p2, Lpk1;->n:Ljava/lang/String;

    .line 18
    .line 19
    iget-boolean v5, p2, Lpk1;->o:Z

    .line 20
    .line 21
    invoke-direct/range {v0 .. v5}, Lb81;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public bridge synthetic newTextRecognizerWithOptions(Lq30;Lpk1;)Lgk1;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Lcom/google/mlkit/vision/text/bundled/common/BundledTextRecognizerCreator;->newTextRecognizerWithOptions(Lq30;Lpk1;)Lb81;

    move-result-object p0

    return-object p0
.end method
