.class public final Lst0;
.super Landroid/speech/tts/UtteranceProgressListener;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# virtual methods
.method public final onDone(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->b(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final onError(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->c(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final onRangeStart(Ljava/lang/String;III)V
    .locals 0

    .line 1
    invoke-static {p2, p3, p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->a(IILjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final onStart(Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->d(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final onStop(Ljava/lang/String;Z)V
    .locals 0

    .line 1
    if-eqz p2, :cond_0

    .line 2
    .line 3
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->b(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void

    .line 7
    :cond_0
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->c(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
