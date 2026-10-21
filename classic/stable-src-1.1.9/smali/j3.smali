.class public final synthetic Lj3;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final j:Lj3;

.field public static final synthetic k:Lj3;

.field public static final synthetic l:Lj3;

.field public static final synthetic m:Lj3;


# instance fields
.field public final synthetic c:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lj3;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lj3;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lj3;->j:Lj3;

    .line 8
    .line 9
    new-instance v0, Lj3;

    .line 10
    .line 11
    const/16 v1, 0x8

    .line 12
    .line 13
    invoke-direct {v0, v1}, Lj3;-><init>(I)V

    .line 14
    .line 15
    .line 16
    sput-object v0, Lj3;->k:Lj3;

    .line 17
    .line 18
    new-instance v0, Lj3;

    .line 19
    .line 20
    const/16 v1, 0xa

    .line 21
    .line 22
    invoke-direct {v0, v1}, Lj3;-><init>(I)V

    .line 23
    .line 24
    .line 25
    sput-object v0, Lj3;->l:Lj3;

    .line 26
    .line 27
    new-instance v0, Lj3;

    .line 28
    .line 29
    const/16 v1, 0xb

    .line 30
    .line 31
    invoke-direct {v0, v1}, Lj3;-><init>(I)V

    .line 32
    .line 33
    .line 34
    sput-object v0, Lj3;->m:Lj3;

    .line 35
    .line 36
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 8
    iput p1, p0, Lj3;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcf;)V
    .locals 0

    const/4 p1, 0x2

    iput p1, p0, Lj3;->c:I

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ly31;I)V
    .locals 0

    .line 1
    const/4 p1, 0x1

    .line 2
    iput p1, p0, Lj3;->c:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method private final a()V
    .locals 0

    .line 1
    return-void
.end method

.method private final b()V
    .locals 0

    .line 1
    return-void
.end method

.method private final synthetic c()V
    .locals 0

    .line 1
    return-void
.end method

.method private final d()V
    .locals 0

    .line 1
    return-void
.end method

.method private final synthetic e()V
    .locals 0

    .line 1
    return-void
.end method

.method private final f()V
    .locals 0

    .line 1
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 1
    iget v0, p0, Lj3;->c:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :pswitch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 10
    .line 11
    const-string v0, "Span was closed by an invalid call to SpanEndSignal.run()"

    .line 12
    .line 13
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    throw p0

    .line 17
    :pswitch_1
    return-void

    .line 18
    :pswitch_2
    sget-object p0, Lorg/mozilla/gecko/SpeechSynthesisService;->a:Landroid/speech/tts/TextToSpeech;

    .line 19
    .line 20
    if-nez p0, :cond_0

    .line 21
    .line 22
    const-string p0, "GeckoSpeechSynthesis"

    .line 23
    .line 24
    const-string v0, "TextToSpeech is not initialized"

    .line 25
    .line 26
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    .line 28
    .line 29
    goto/16 :goto_5

    .line 30
    .line 31
    :cond_0
    invoke-virtual {p0}, Landroid/speech/tts/TextToSpeech;->getDefaultLanguage()Ljava/util/Locale;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    sget-object v3, Lorg/mozilla/gecko/SpeechSynthesisService;->a:Landroid/speech/tts/TextToSpeech;

    .line 36
    .line 37
    invoke-virtual {v3}, Landroid/speech/tts/TextToSpeech;->getAvailableLanguages()Ljava/util/Set;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    if-eqz v3, :cond_1

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_1
    new-instance v3, Ljava/util/HashSet;

    .line 45
    .line 46
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 47
    .line 48
    .line 49
    invoke-static {}, Ljava/util/Locale;->getAvailableLocales()[Ljava/util/Locale;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    array-length v5, v4

    .line 54
    move v6, v2

    .line 55
    :goto_0
    if-ge v6, v5, :cond_3

    .line 56
    .line 57
    aget-object v7, v4, v6

    .line 58
    .line 59
    invoke-virtual {v7}, Ljava/util/Locale;->getVariant()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v8

    .line 63
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    .line 64
    .line 65
    .line 66
    move-result v8

    .line 67
    if-eqz v8, :cond_2

    .line 68
    .line 69
    sget-object v8, Lorg/mozilla/gecko/SpeechSynthesisService;->a:Landroid/speech/tts/TextToSpeech;

    .line 70
    .line 71
    invoke-virtual {v8, v7}, Landroid/speech/tts/TextToSpeech;->isLanguageAvailable(Ljava/util/Locale;)I

    .line 72
    .line 73
    .line 74
    move-result v8

    .line 75
    if-lez v8, :cond_2

    .line 76
    .line 77
    invoke-virtual {v3, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    :cond_2
    add-int/lit8 v6, v6, 0x1

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 88
    .line 89
    .line 90
    move-result v4

    .line 91
    if-eqz v4, :cond_6

    .line 92
    .line 93
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    check-cast v4, Ljava/util/Locale;

    .line 98
    .line 99
    invoke-virtual {p0, v4}, Landroid/speech/tts/TextToSpeech;->getFeatures(Ljava/util/Locale;)Ljava/util/Set;

    .line 100
    .line 101
    .line 102
    move-result-object v5

    .line 103
    if-eqz v5, :cond_4

    .line 104
    .line 105
    const-string v6, "embeddedTts"

    .line 106
    .line 107
    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    if-eqz v5, :cond_4

    .line 112
    .line 113
    move v5, v1

    .line 114
    goto :goto_3

    .line 115
    :cond_4
    move v5, v2

    .line 116
    :goto_3
    invoke-virtual {v4}, Ljava/util/Locale;->toString()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v6

    .line 120
    const-string v7, "moz-tts:android:"

    .line 121
    .line 122
    invoke-static {v7, v6}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v7

    .line 126
    invoke-virtual {v4}, Ljava/util/Locale;->getDisplayName()Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v8

    .line 130
    const-string v9, "_"

    .line 131
    .line 132
    const-string v10, "-"

    .line 133
    .line 134
    invoke-virtual {v6, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v6

    .line 138
    xor-int/2addr v5, v1

    .line 139
    if-ne v0, v4, :cond_5

    .line 140
    .line 141
    move v4, v1

    .line 142
    goto :goto_4

    .line 143
    :cond_5
    move v4, v2

    .line 144
    :goto_4
    invoke-static {v7, v8, v6, v5, v4}, Lorg/mozilla/gecko/SpeechSynthesisService;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 145
    .line 146
    .line 147
    goto :goto_2

    .line 148
    :cond_6
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->e()V

    .line 149
    .line 150
    .line 151
    :goto_5
    return-void

    .line 152
    :pswitch_3
    invoke-static {}, Lux0;->c()V

    .line 153
    .line 154
    .line 155
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->runUiThreadCallback()J

    .line 156
    .line 157
    .line 158
    move-result-wide v0

    .line 159
    const-wide/16 v2, 0x0

    .line 160
    .line 161
    cmp-long v2, v0, v2

    .line 162
    .line 163
    if-ltz v2, :cond_7

    .line 164
    .line 165
    sget-object v2, Lux0;->b:Landroid/os/Handler;

    .line 166
    .line 167
    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 168
    .line 169
    .line 170
    :cond_7
    return-void

    .line 171
    :pswitch_4
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->s:Lkx;

    .line 172
    .line 173
    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->t:I

    .line 174
    .line 175
    invoke-interface {p0, v0}, Lkx;->a(I)Landroid/view/Display;

    .line 176
    .line 177
    .line 178
    return-void

    .line 179
    :pswitch_5
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->b()Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 180
    .line 181
    .line 182
    move-result-object p0

    .line 183
    const/4 v0, 0x4

    .line 184
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->d(I)V

    .line 185
    .line 186
    .line 187
    return-void

    .line 188
    :pswitch_6
    :try_start_0
    const-string p0, "EmojiCompat.EmojiCompatInitializer.run"

    .line 189
    .line 190
    sget v0, Lty0;->a:I

    .line 191
    .line 192
    invoke-static {p0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    sget-object p0, Lds;->j:Lds;

    .line 196
    .line 197
    if-eqz p0, :cond_8

    .line 198
    .line 199
    goto :goto_6

    .line 200
    :cond_8
    move v1, v2

    .line 201
    :goto_6
    if-eqz v1, :cond_9

    .line 202
    .line 203
    invoke-static {}, Lds;->a()Lds;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    invoke-virtual {p0}, Lds;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    .line 209
    .line 210
    :cond_9
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 211
    .line 212
    .line 213
    return-void

    .line 214
    :catchall_0
    move-exception p0

    .line 215
    sget v0, Lty0;->a:I

    .line 216
    .line 217
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 218
    .line 219
    .line 220
    throw p0

    .line 221
    :pswitch_7
    return-void

    .line 222
    :pswitch_8
    sget p0, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/AlarmManagerSchedulerBroadcastReceiver;->a:I

    .line 223
    .line 224
    return-void

    .line 225
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
