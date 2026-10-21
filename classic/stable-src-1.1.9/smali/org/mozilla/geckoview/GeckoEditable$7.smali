.class Lorg/mozilla/geckoview/GeckoEditable$7;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;

.field final synthetic val$flags:I

.field final synthetic val$force:Z

.field final synthetic val$state:I


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;IZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iput p2, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$flags:I

    .line 4
    .line 5
    iput-boolean p3, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$force:Z

    .line 6
    .line 7
    iput p4, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$state:I

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 2
    .line 3
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoEditable;->mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x0

    .line 10
    const/4 v2, 0x1

    .line 11
    if-le v0, v2, :cond_0

    .line 12
    .line 13
    move v0, v2

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    move v0, v1

    .line 16
    :goto_0
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 17
    .line 18
    iget-object v3, v3, Lorg/mozilla/geckoview/GeckoEditable;->mSession:Ljava/lang/ref/WeakReference;

    .line 19
    .line 20
    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    check-cast v3, Lorg/mozilla/geckoview/GeckoSession;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    .line 26
    if-nez v3, :cond_2

    .line 27
    .line 28
    :cond_1
    :goto_1
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 29
    .line 30
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 31
    .line 32
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_2
    :try_start_1
    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    invoke-virtual {v4}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    if-eqz v4, :cond_4

    .line 45
    .line 46
    invoke-virtual {v4}, Landroid/view/View;->hasFocus()Z

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    if-eqz v4, :cond_3

    .line 51
    .line 52
    goto :goto_2

    .line 53
    :cond_3
    move v4, v1

    .line 54
    goto :goto_3

    .line 55
    :catchall_0
    move-exception v0

    .line 56
    goto :goto_4

    .line 57
    :cond_4
    :goto_2
    move v4, v2

    .line 58
    :goto_3
    iget v5, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$flags:I

    .line 59
    .line 60
    and-int/lit8 v5, v5, 0x2

    .line 61
    .line 62
    if-eqz v5, :cond_5

    .line 63
    .line 64
    move v1, v2

    .line 65
    :cond_5
    iget-boolean v5, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$force:Z

    .line 66
    .line 67
    if-nez v5, :cond_6

    .line 68
    .line 69
    if-nez v0, :cond_1

    .line 70
    .line 71
    if-eqz v4, :cond_1

    .line 72
    .line 73
    if-nez v1, :cond_6

    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_6
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 77
    .line 78
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->h(Lorg/mozilla/geckoview/GeckoEditable;)Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    if-eqz v0, :cond_7

    .line 83
    .line 84
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 85
    .line 86
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->h(Lorg/mozilla/geckoview/GeckoEditable;)Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->cancel()V

    .line 91
    .line 92
    .line 93
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 94
    .line 95
    const/4 v1, 0x0

    .line 96
    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable;->N(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;)V

    .line 97
    .line 98
    .line 99
    :cond_7
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$state:I

    .line 100
    .line 101
    if-nez v0, :cond_8

    .line 102
    .line 103
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 104
    .line 105
    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 106
    .line 107
    invoke-direct {v1, v3}, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 108
    .line 109
    .line 110
    invoke-static {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable;->N(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;)V

    .line 111
    .line 112
    .line 113
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 114
    .line 115
    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->h(Lorg/mozilla/geckoview/GeckoEditable;)Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    sget-object v1, Lux0;->b:Landroid/os/Handler;

    .line 120
    .line 121
    const-wide/16 v2, 0x64

    .line 122
    .line 123
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 124
    .line 125
    .line 126
    goto :goto_1

    .line 127
    :cond_8
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 128
    .line 129
    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 130
    .line 131
    .line 132
    const-string v1, "force"

    .line 133
    .line 134
    iget-boolean v4, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->val$force:Z

    .line 135
    .line 136
    xor-int/2addr v2, v4

    .line 137
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->p(Ljava/lang/String;Z)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    .line 141
    .line 142
    .line 143
    move-result-object v1

    .line 144
    const-string v2, "GeckoView:ZoomToInput"

    .line 145
    .line 146
    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    invoke-interface {v0, v3}, Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;->showSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 158
    .line 159
    .line 160
    goto/16 :goto_1

    .line 161
    .line 162
    :goto_4
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable$7;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    .line 163
    .line 164
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 165
    .line 166
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 167
    .line 168
    .line 169
    throw v0
.end method
