.class public final Lrt0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# virtual methods
.method public final onInit(I)V
    .locals 0

    .line 1
    const-string p0, "GeckoSpeechSynthesis"

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    const-string p1, "Failed to initialize TextToSpeech"

    .line 6
    .line 7
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    sget-object p1, Lorg/mozilla/gecko/SpeechSynthesisService;->a:Landroid/speech/tts/TextToSpeech;

    .line 12
    .line 13
    if-nez p1, :cond_1

    .line 14
    .line 15
    const-string p1, "TextToSpeech is not initialized"

    .line 16
    .line 17
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    new-instance p0, Lst0;

    .line 22
    .line 23
    invoke-direct {p0}, Landroid/speech/tts/UtteranceProgressListener;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1, p0}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I

    .line 27
    .line 28
    .line 29
    :goto_0
    new-instance p0, Lj3;

    .line 30
    .line 31
    const/4 p1, 0x7

    .line 32
    invoke-direct {p0, p1}, Lj3;-><init>(I)V

    .line 33
    .line 34
    .line 35
    invoke-static {p0}, Lux0;->e(Ljava/lang/Runnable;)V

    .line 36
    .line 37
    .line 38
    return-void
.end method
