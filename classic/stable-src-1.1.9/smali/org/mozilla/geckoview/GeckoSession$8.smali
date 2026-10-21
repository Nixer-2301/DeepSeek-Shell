.class Lorg/mozilla/geckoview/GeckoSession$8;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 194
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$8;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 3

    .line 1
    new-instance p4, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v0, "handleMessage "

    .line 4
    .line 5
    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string v0, " uri="

    .line 12
    .line 13
    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    const-string v0, "uri"

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    invoke-virtual {p3, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p4

    .line 30
    const-string v2, "GeckoSession"

    .line 31
    .line 32
    invoke-static {v2, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    const-string p4, "GeckoView:PageStart"

    .line 36
    .line 37
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result p4

    .line 41
    if-eqz p4, :cond_1

    .line 42
    .line 43
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 44
    .line 45
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 46
    .line 47
    .line 48
    move-result-object p2

    .line 49
    if-eqz p2, :cond_0

    .line 50
    .line 51
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 52
    .line 53
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 54
    .line 55
    .line 56
    move-result-object p2

    .line 57
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 58
    .line 59
    invoke-interface {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 60
    .line 61
    .line 62
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 63
    .line 64
    invoke-virtual {p3, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onPageStart(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :cond_1
    const-string p4, "GeckoView:PageStop"

    .line 73
    .line 74
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result p4

    .line 78
    const/4 v0, 0x0

    .line 79
    if-eqz p4, :cond_2

    .line 80
    .line 81
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 82
    .line 83
    const-string p2, "success"

    .line 84
    .line 85
    invoke-virtual {p3, p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 86
    .line 87
    .line 88
    move-result p2

    .line 89
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onPageStop(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 90
    .line 91
    .line 92
    return-void

    .line 93
    :cond_2
    const-string p4, "GeckoView:ProgressChanged"

    .line 94
    .line 95
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result p4

    .line 99
    if-eqz p4, :cond_3

    .line 100
    .line 101
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 102
    .line 103
    const-string p2, "progress"

    .line 104
    .line 105
    invoke-virtual {p3, v0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 106
    .line 107
    .line 108
    move-result p2

    .line 109
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onProgressChange(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_3
    const-string p4, "GeckoView:SecurityChanged"

    .line 114
    .line 115
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result p4

    .line 119
    if-eqz p4, :cond_4

    .line 120
    .line 121
    const-string p2, "identity"

    .line 122
    .line 123
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 124
    .line 125
    .line 126
    move-result-object p2

    .line 127
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 128
    .line 129
    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;

    .line 130
    .line 131
    invoke-direct {p3, p2}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 132
    .line 133
    .line 134
    invoke-interface {p1, p0, p3}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onSecurityChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;)V

    .line 135
    .line 136
    .line 137
    return-void

    .line 138
    :cond_4
    const-string p4, "GeckoView:StateUpdated"

    .line 139
    .line 140
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    move-result p2

    .line 144
    if-eqz p2, :cond_5

    .line 145
    .line 146
    const-string p2, "data"

    .line 147
    .line 148
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->f(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    .line 149
    .line 150
    .line 151
    move-result-object p2

    .line 152
    if-eqz p2, :cond_5

    .line 153
    .line 154
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 155
    .line 156
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getHistoryDelegate()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;

    .line 157
    .line 158
    .line 159
    move-result-object p3

    .line 160
    if-nez p3, :cond_5

    .line 161
    .line 162
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 163
    .line 164
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->r(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 165
    .line 166
    .line 167
    move-result-object p3

    .line 168
    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->updateSessionState(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 169
    .line 170
    .line 171
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 172
    .line 173
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 174
    .line 175
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->r(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 176
    .line 177
    .line 178
    move-result-object p3

    .line 179
    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {p2}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 183
    .line 184
    .line 185
    move-result p3

    .line 186
    if-nez p3, :cond_5

    .line 187
    .line 188
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 189
    .line 190
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onSessionStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 191
    .line 192
    .line 193
    :cond_5
    return-void
.end method
