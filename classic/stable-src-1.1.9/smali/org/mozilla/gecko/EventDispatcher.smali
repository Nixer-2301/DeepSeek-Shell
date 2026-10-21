.class public final Lorg/mozilla/gecko/EventDispatcher;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/EventDispatcher$NativeCallbackDelegate;
    }
.end annotation


# static fields
.field private static final ATTACHED:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final DEFAULT_UI_EVENTS_COUNT:I = 0x80

.field private static final DETACHED:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final INSTANCE:Lorg/mozilla/gecko/EventDispatcher;

.field private static final LOGTAG:Ljava/lang/String; = "GeckoEventDispatcher"

.field private static final REATTACHING:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static sDispatchers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/EventDispatcher;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAttachedToGecko:Z

.field private final mListeners:Lmg0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmg0;"
        }
    .end annotation
.end field

.field private final mName:Ljava/lang/String;

.field private final mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private mPendingMessages:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lmt;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/gecko/EventDispatcher;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/gecko/EventDispatcher;->INSTANCE:Lorg/mozilla/gecko/EventDispatcher;

    .line 7
    .line 8
    new-instance v0, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    .line 14
    .line 15
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lmg0;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Lmg0;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 11
    .line 12
    new-instance v0, Ljava/util/ArrayDeque;

    .line 13
    .line 14
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 18
    .line 19
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->l:Lorg/mozilla/gecko/NativeQueue;

    .line 20
    .line 21
    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 25
    .line 26
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 27
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 28
    new-instance v0, Lmg0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmg0;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 29
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 30
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->l:Lorg/mozilla/gecko/NativeQueue;

    .line 31
    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 32
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/NativeQueue;)V
    .locals 2

    .line 33
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 34
    new-instance v0, Lmg0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmg0;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 35
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 36
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    const/4 p1, 0x0

    .line 37
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    return-void
.end method

.method public static byName(Ljava/lang/String;)Lorg/mozilla/gecko/EventDispatcher;
    .locals 3
    .annotation build Lorg/mozilla/gecko/annotation/ReflectionTarget;
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    .line 5
    .line 6
    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    check-cast v1, Lorg/mozilla/gecko/EventDispatcher;

    .line 11
    .line 12
    if-nez v1, :cond_0

    .line 13
    .line 14
    new-instance v1, Lorg/mozilla/gecko/EventDispatcher;

    .line 15
    .line 16
    invoke-direct {v1, p0}, Lorg/mozilla/gecko/EventDispatcher;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    sget-object v2, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    .line 20
    .line 21
    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catchall_0
    move-exception p0

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    :goto_0
    monitor-exit v0

    .line 28
    return-object v1

    .line 29
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    throw p0
.end method

.method private dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/EventDispatcher;->isReadyForDispatchingToGecko()Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_2

    .line 7
    .line 8
    iget-boolean v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    .line 9
    .line 10
    if-eqz v1, :cond_2

    .line 11
    .line 12
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/EventDispatcher;->hasGeckoListener(Ljava/lang/String;)Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_2

    .line 17
    .line 18
    if-nez p3, :cond_0

    .line 19
    .line 20
    const/4 p3, 0x0

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    instance-of v0, p3, Lorg/mozilla/gecko/EventDispatcher$NativeCallbackDelegate;

    .line 23
    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/a;

    .line 28
    .line 29
    invoke-direct {v0, p3}, Lorg/mozilla/gecko/a;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 30
    .line 31
    .line 32
    move-object p3, v0

    .line 33
    :goto_0
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToGecko(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 34
    .line 35
    .line 36
    monitor-exit p0

    .line 37
    return-void

    .line 38
    :catchall_0
    move-exception p1

    .line 39
    goto :goto_1

    .line 40
    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Z)Z

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    throw p1
.end method

.method private native dispatchToGecko(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const/4 v0, 0x1

    .line 177
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Z)Z

    move-result p0

    return p0
.end method

.method private dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Z)Z
    .locals 10

    .line 1
    iget-object v6, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 2
    .line 3
    monitor-enter v6

    .line 4
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 5
    .line 6
    iget-object v2, v2, Lmg0;->a:Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-virtual {v2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    const/4 v4, 0x0

    .line 13
    const/4 v7, 0x1

    .line 14
    if-eqz v2, :cond_3

    .line 15
    .line 16
    if-nez p3, :cond_0

    .line 17
    .line 18
    move-object v5, v4

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    instance-of v2, p3, Lorg/mozilla/gecko/EventDispatcher$NativeCallbackDelegate;

    .line 21
    .line 22
    if-eqz v2, :cond_1

    .line 23
    .line 24
    move-object v5, p3

    .line 25
    goto :goto_0

    .line 26
    :cond_1
    new-instance v2, Lorg/mozilla/gecko/a;

    .line 27
    .line 28
    invoke-direct {v2, p3}, Lorg/mozilla/gecko/a;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 29
    .line 30
    .line 31
    move-object v5, v2

    .line 32
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 33
    .line 34
    invoke-virtual {v0, p1}, Lmg0;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object v8

    .line 42
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_2

    .line 47
    .line 48
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    move-object v2, v0

    .line 53
    check-cast v2, Lzd;

    .line 54
    .line 55
    sget-object v9, Lux0;->b:Landroid/os/Handler;

    .line 56
    .line 57
    new-instance v0, Lkt;

    .line 58
    .line 59
    move-object v1, p0

    .line 60
    move-object v3, p1

    .line 61
    move-object v4, p2

    .line 62
    invoke-direct/range {v0 .. v5}, Lkt;-><init>(Lorg/mozilla/gecko/EventDispatcher;Lzd;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v9, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 66
    .line 67
    .line 68
    goto :goto_1

    .line 69
    :catchall_0
    move-exception v0

    .line 70
    goto/16 :goto_5

    .line 71
    .line 72
    :cond_2
    monitor-exit v6

    .line 73
    return v7

    .line 74
    :cond_3
    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    if-nez p4, :cond_6

    .line 76
    .line 77
    iget-object v6, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 78
    .line 79
    const-string v8, "dispatchToGecko"

    .line 80
    .line 81
    const-class v1, Ljava/lang/String;

    .line 82
    .line 83
    const-class v2, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 84
    .line 85
    move-object v3, v4

    .line 86
    const-class v4, Lorg/mozilla/gecko/util/EventCallback;

    .line 87
    .line 88
    if-nez p3, :cond_4

    .line 89
    .line 90
    :goto_2
    move-object v0, v1

    .line 91
    move-object v5, v3

    .line 92
    move-object v1, p1

    .line 93
    move-object v3, p2

    .line 94
    goto :goto_3

    .line 95
    :cond_4
    instance-of v3, p3, Lorg/mozilla/gecko/EventDispatcher$NativeCallbackDelegate;

    .line 96
    .line 97
    if-eqz v3, :cond_5

    .line 98
    .line 99
    move-object v3, p2

    .line 100
    move-object v5, p3

    .line 101
    move-object v0, v1

    .line 102
    move-object v1, p1

    .line 103
    goto :goto_3

    .line 104
    :cond_5
    new-instance v3, Lorg/mozilla/gecko/a;

    .line 105
    .line 106
    invoke-direct {v3, p3}, Lorg/mozilla/gecko/a;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 107
    .line 108
    .line 109
    goto :goto_2

    .line 110
    :goto_3
    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v5

    .line 114
    monitor-enter v6

    .line 115
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 116
    .line 117
    .line 118
    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 119
    move-object v1, v6

    .line 120
    :try_start_2
    iget-object v6, v1, Lorg/mozilla/gecko/NativeQueue;->b:Lch0;

    .line 121
    .line 122
    move-object v4, p0

    .line 123
    move-object v3, v8

    .line 124
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/gecko/NativeQueue;->d(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lch0;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 125
    .line 126
    .line 127
    monitor-exit v1

    .line 128
    return v7

    .line 129
    :catchall_1
    move-exception v0

    .line 130
    goto :goto_4

    .line 131
    :catchall_2
    move-exception v0

    .line 132
    move-object v1, v6

    .line 133
    :goto_4
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 134
    throw v0

    .line 135
    :cond_6
    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 136
    .line 137
    if-eqz v1, :cond_7

    .line 138
    .line 139
    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 140
    .line 141
    monitor-enter v1

    .line 142
    :try_start_4
    iget-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 143
    .line 144
    new-instance v4, Lmt;

    .line 145
    .line 146
    invoke-direct {v4, p1, p2, p3}, Lmt;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 147
    .line 148
    .line 149
    invoke-interface {v2, v4}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 150
    .line 151
    .line 152
    monitor-exit v1

    .line 153
    return v7

    .line 154
    :catchall_3
    move-exception v0

    .line 155
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 156
    throw v0

    .line 157
    :cond_7
    const-string v1, "No listener for "

    .line 158
    .line 159
    invoke-static {v1, p1}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v1

    .line 163
    if-eqz p3, :cond_8

    .line 164
    .line 165
    invoke-interface {p3, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 166
    .line 167
    .line 168
    :cond_8
    const-string v0, "GeckoEventDispatcher"

    .line 169
    .line 170
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    .line 172
    .line 173
    const/4 v0, 0x0

    .line 174
    return v0

    .line 175
    :goto_5
    :try_start_5
    monitor-exit v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 176
    throw v0
.end method

.method private dispose(Z)V
    .locals 2

    .line 1
    sget-object v0, Lux0;->c:Landroid/os/Handler;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    new-instance v1, Lht;

    .line 7
    .line 8
    invoke-direct {v1, p0, p1}, Lht;-><init>(Lorg/mozilla/gecko/EventDispatcher;Z)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method private flush([Ljava/lang/String;)V
    .locals 4

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 11
    .line 12
    monitor-enter p1

    .line 13
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 14
    .line 15
    new-instance v2, Ljava/util/ArrayDeque;

    .line 16
    .line 17
    invoke-interface {v1}, Ljava/util/Deque;->size()I

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    invoke-direct {v2, v3}, Ljava/util/ArrayDeque;-><init>(I)V

    .line 22
    .line 23
    .line 24
    iput-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 25
    .line 26
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 27
    :goto_0
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    if-nez p1, :cond_1

    .line 32
    .line 33
    invoke-interface {v1}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    check-cast p1, Lmt;

    .line 38
    .line 39
    iget-object v2, p1, Lmt;->a:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    if-eqz v2, :cond_0

    .line 46
    .line 47
    iget-object v2, p1, Lmt;->a:Ljava/lang/String;

    .line 48
    .line 49
    iget-object v3, p1, Lmt;->b:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 50
    .line 51
    iget-object p1, p1, Lmt;->c:Lorg/mozilla/gecko/util/EventCallback;

    .line 52
    .line 53
    invoke-direct {p0, v2, v3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)Z

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_0
    iget-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 58
    .line 59
    monitor-enter v2

    .line 60
    :try_start_1
    iget-object v3, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 61
    .line 62
    invoke-interface {v3, p1}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    monitor-exit v2

    .line 66
    goto :goto_0

    .line 67
    :catchall_0
    move-exception p0

    .line 68
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    throw p0

    .line 70
    :cond_1
    return-void

    .line 71
    :catchall_1
    move-exception p0

    .line 72
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 73
    throw p0
.end method

.method public static getInstance()Lorg/mozilla/gecko/EventDispatcher;
    .locals 1
    .annotation build Lorg/mozilla/gecko/annotation/ReflectionTarget;
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    sget-object v0, Lorg/mozilla/gecko/EventDispatcher;->INSTANCE:Lorg/mozilla/gecko/EventDispatcher;

    .line 2
    .line 3
    return-object v0
.end method

.method private native hasGeckoListener(Ljava/lang/String;)Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static bridge synthetic i(Lorg/mozilla/gecko/EventDispatcher;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    .line 2
    .line 3
    return p0
.end method

.method private isReadyForDispatchingToGecko()Z
    .locals 1

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 2
    .line 3
    iget-object v0, p0, Lorg/mozilla/gecko/NativeQueue;->a:Lch0;

    .line 4
    .line 5
    iget-object p0, p0, Lorg/mozilla/gecko/NativeQueue;->b:Lch0;

    .line 6
    .line 7
    invoke-interface {v0, p0}, Lch0;->isAtLeast(Lch0;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method private query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljt;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljt;-><init>(Lorg/mozilla/gecko/EventDispatcher;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method

.method private declared-synchronized setAttachedToGecko(I)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    invoke-direct {p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :catchall_0
    move-exception p1

    .line 14
    goto :goto_1

    .line 15
    :cond_0
    :goto_0
    const/4 v0, 0x1

    .line 16
    if-ne p1, v0, :cond_1

    .line 17
    .line 18
    move v1, v0

    .line 19
    :cond_1
    iput-boolean v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    .line 21
    monitor-exit p0

    .line 22
    return-void

    .line 23
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 24
    throw p1
.end method


# virtual methods
.method public dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public finalize()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public hasListener(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 5
    .line 6
    iget-object p0, p0, Lmg0;->a:Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    monitor-exit v0

    .line 13
    return p0

    .line 14
    :catchall_0
    move-exception p0

    .line 15
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p0
.end method

.method public queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public queryBoolean(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public varargs registerUiThreadListener(Lzd;[Ljava/lang/String;)V
    .locals 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 2
    .line 3
    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    :try_start_1
    array-length v1, p2

    .line 5
    const/4 v2, 0x0

    .line 6
    :goto_0
    if-ge v2, v1, :cond_0

    .line 7
    .line 8
    aget-object v3, p2, v2

    .line 9
    .line 10
    iget-object v4, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 11
    .line 12
    invoke-virtual {v4, v3, p1}, Lmg0;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    add-int/lit8 v2, v2, 0x1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :catchall_0
    move-exception p0

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/EventDispatcher;->flush([Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    monitor-exit v0

    .line 24
    return-void

    .line 25
    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    :try_start_2
    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 27
    :catch_0
    move-exception p0

    .line 28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 29
    .line 30
    const-string p2, "Invalid new list type"

    .line 31
    .line 32
    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 33
    .line 34
    .line 35
    throw p1
.end method

.method public shutdown()V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    .line 7
    .line 8
    invoke-virtual {p0}, Lorg/mozilla/gecko/EventDispatcher;->shutdownNative()V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V

    .line 12
    .line 13
    .line 14
    sget-object v0, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    .line 15
    .line 16
    monitor-enter v0

    .line 17
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    .line 18
    .line 19
    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    monitor-exit v0

    .line 26
    return-void

    .line 27
    :catchall_0
    move-exception p0

    .line 28
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    throw p0

    .line 30
    :cond_0
    const-string p0, "Only named EventDispatcher\'s can be shut down."

    .line 31
    .line 32
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public native shutdownNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public varargs unregisterUiThreadListener(Lzd;[Ljava/lang/String;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    array-length v1, p2

    .line 5
    const/4 v2, 0x0

    .line 6
    :goto_0
    if-ge v2, v1, :cond_2

    .line 7
    .line 8
    aget-object v3, p2, v2

    .line 9
    .line 10
    iget-object v4, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lmg0;

    .line 11
    .line 12
    iget-object v4, v4, Lmg0;->a:Ljava/util/HashMap;

    .line 13
    .line 14
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v5

    .line 18
    if-nez v5, :cond_0

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    check-cast v5, Ljava/util/List;

    .line 26
    .line 27
    invoke-interface {v5, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    if-eqz v5, :cond_1

    .line 35
    .line 36
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :catchall_0
    move-exception p0

    .line 43
    goto :goto_2

    .line 44
    :cond_2
    monitor-exit v0

    .line 45
    return-void

    .line 46
    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    throw p0
.end method
