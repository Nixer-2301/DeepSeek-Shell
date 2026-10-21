.class public final Lv6;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lvs;
.implements Llw0;
.implements Lwl;
.implements Ltr0;
.implements Ldq0;
.implements Lev;
.implements Lhv0;


# static fields
.field public static volatile m:Lv6;

.field public static final n:Ljava/lang/Object;

.field public static final o:Ll80;

.field public static final p:Ll80;

.field public static final q:Ll80;

.field public static final r:Le60;

.field public static s:Lv6;


# instance fields
.field public final synthetic c:I

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lv6;->n:Ljava/lang/Object;

    .line 7
    .line 8
    new-instance v0, Ll80;

    .line 9
    .line 10
    const/4 v1, 0x1

    .line 11
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    const/4 v4, 0x0

    .line 17
    invoke-direct {v0, v2, v3, v4, v1}, Ll80;-><init>(JII)V

    .line 18
    .line 19
    .line 20
    sput-object v0, Lv6;->o:Ll80;

    .line 21
    .line 22
    new-instance v0, Ll80;

    .line 23
    .line 24
    const/4 v1, 0x2

    .line 25
    const/4 v4, 0x1

    .line 26
    invoke-direct {v0, v2, v3, v1, v4}, Ll80;-><init>(JII)V

    .line 27
    .line 28
    .line 29
    sput-object v0, Lv6;->p:Ll80;

    .line 30
    .line 31
    new-instance v0, Ll80;

    .line 32
    .line 33
    const/4 v1, 0x3

    .line 34
    invoke-direct {v0, v2, v3, v1, v4}, Ll80;-><init>(JII)V

    .line 35
    .line 36
    .line 37
    sput-object v0, Lv6;->q:Ll80;

    .line 38
    .line 39
    new-instance v0, Le60;

    .line 40
    .line 41
    const/4 v1, 0x4

    .line 42
    invoke-direct {v0, v1}, Le60;-><init>(I)V

    .line 43
    .line 44
    .line 45
    sput-object v0, Lv6;->r:Le60;

    .line 46
    .line 47
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, Lv6;->c:I

    sparse-switch p1, :sswitch_data_0

    .line 1151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    new-instance p1, Ljava/util/HashMap;

    .line 1152
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lv6;->k:Ljava/lang/Object;

    sget-object p1, Lv6;->r:Le60;

    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    return-void

    .line 1153
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    new-instance p1, Ljava/util/HashMap;

    .line 1154
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lv6;->k:Ljava/lang/Object;

    sget-object p1, Le60;->d:Le60;

    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    return-void

    .line 1155
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1156
    new-instance p1, Lqg0;

    const/4 v0, 0x6

    .line 1157
    invoke-direct {p1, v0}, Lqg0;-><init>(I)V

    .line 1158
    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xb -> :sswitch_1
        0x1d -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(IZ)V
    .locals 0

    .line 1175
    iput p1, p0, Lv6;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lv6;->c:I

    .line 1185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1186
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    .line 1187
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lv6;->k:Ljava/lang/Object;

    .line 1188
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V
    .locals 1

    const/16 v0, 0x17

    iput v0, p0, Lv6;->c:I

    .line 1176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1177
    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    .line 1178
    iput-object p2, p0, Lv6;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/location/LocationManager;)V
    .locals 1

    const/16 v0, 0x1a

    iput v0, p0, Lv6;->c:I

    .line 1179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1180
    new-instance v0, La01;

    .line 1181
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1182
    iput-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 1183
    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    .line 1184
    iput-object p2, p0, Lv6;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lho0;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lv6;->c:I

    .line 1219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1220
    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1149
    iput p4, p0, Lv6;->c:I

    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    iput-object p2, p0, Lv6;->k:Ljava/lang/Object;

    iput-object p3, p0, Lv6;->l:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V
    .locals 0

    .line 1150
    iput p4, p0, Lv6;->c:I

    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    iput-object p2, p0, Lv6;->j:Ljava/lang/Object;

    iput-object p3, p0, Lv6;->k:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    iput p2, p0, Lv6;->c:I

    packed-switch p2, :pswitch_data_0

    .line 1207
    const-string p2, "ExoPlayer:Loader:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1208
    sget-object p2, Lb11;->a:Ljava/lang/String;

    .line 1209
    new-instance p2, Lvi;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Lvi;-><init>(Ljava/lang/String;I)V

    invoke-static {p2}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    .line 1210
    new-instance p2, Loy;

    const/16 v0, 0x17

    invoke-direct {p2, v0}, Loy;-><init>(I)V

    .line 1211
    new-instance v0, Lho0;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lho0;-><init>(Ljava/util/concurrent/Executor;Ljava/lang/Object;I)V

    .line 1212
    invoke-direct {p0, v0}, Lv6;-><init>(Lho0;)V

    return-void

    .line 1213
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1214
    new-instance p2, Lkw;

    invoke-direct {p2}, Lkw;-><init>()V

    .line 1215
    const-string v0, "video/mp2t"

    invoke-static {v0}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lkw;->m:Ljava/lang/String;

    .line 1216
    invoke-static {p1}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lkw;->n:Ljava/lang/String;

    .line 1217
    new-instance p1, Llw;

    invoke-direct {p1, p2}, Llw;-><init>(Lkw;)V

    .line 1218
    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Ljava/util/ArrayDeque;Ljava/io/BufferedReader;)V
    .locals 1

    const/16 v0, 0xd

    iput v0, p0, Lv6;->c:I

    .line 1227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1228
    iput-object p1, p0, Lv6;->k:Ljava/lang/Object;

    .line 1229
    iput-object p2, p0, Lv6;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 6

    const/16 v0, 0x1b

    iput v0, p0, Lv6;->c:I

    .line 1159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 1161
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [J

    iput-object v0, p0, Lv6;->k:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 1162
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 1163
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li41;

    mul-int/lit8 v2, v0, 0x2

    .line 1164
    iget-object v3, p0, Lv6;->k:Ljava/lang/Object;

    check-cast v3, [J

    iget-wide v4, v1, Li41;->b:J

    aput-wide v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    .line 1165
    iget-wide v4, v1, Li41;->c:J

    aput-wide v4, v3, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1166
    :cond_0
    iget-object p1, p0, Lv6;->k:Ljava/lang/Object;

    check-cast p1, [J

    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object p1

    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    .line 1167
    invoke-static {p1}, Ljava/util/Arrays;->sort([J)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 1

    const/16 v0, 0xe

    iput v0, p0, Lv6;->c:I

    .line 1172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1173
    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    .line 1174
    new-instance p1, Lm5;

    const/16 v0, 0x16

    invoke-direct {p1, v0}, Lm5;-><init>(I)V

    iput-object p1, p0, Lv6;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lpj0;[I)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, Lv6;->c:I

    .line 1168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1169
    new-instance v0, Luh;

    invoke-direct {v0, p1}, Luh;-><init>(Lpj0;)V

    iput-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 1170
    iput-object p2, p0, Lv6;->l:Ljava/lang/Object;

    .line 1171
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lqw0;)V
    .locals 1

    const/16 v0, 0x16

    iput v0, p0, Lv6;->c:I

    .line 1221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1222
    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    .line 1223
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Luh0;)V
    .locals 23

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    const/16 v0, 0x10

    .line 6
    .line 7
    iput v0, v1, Lv6;->c:I

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    new-instance v3, Landroid/os/Bundle;

    .line 13
    .line 14
    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object v3, v1, Lv6;->l:Ljava/lang/Object;

    .line 18
    .line 19
    iput-object v2, v1, Lv6;->k:Ljava/lang/Object;

    .line 20
    .line 21
    iget-object v3, v2, Luh0;->a:Landroid/content/Context;

    .line 22
    .line 23
    iget-object v4, v2, Luh0;->p:Ljava/util/ArrayList;

    .line 24
    .line 25
    iget-object v5, v2, Luh0;->c:Ljava/util/ArrayList;

    .line 26
    .line 27
    iget-object v6, v2, Luh0;->d:Ljava/util/ArrayList;

    .line 28
    .line 29
    iget-object v7, v2, Luh0;->m:Ljava/lang/String;

    .line 30
    .line 31
    new-instance v8, Landroid/app/Notification$Builder;

    .line 32
    .line 33
    invoke-direct {v8, v3, v7}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    iput-object v8, v1, Lv6;->j:Ljava/lang/Object;

    .line 37
    .line 38
    iget-object v3, v2, Luh0;->o:Landroid/app/Notification;

    .line 39
    .line 40
    iget-wide v9, v3, Landroid/app/Notification;->when:J

    .line 41
    .line 42
    invoke-virtual {v8, v9, v10}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    .line 43
    .line 44
    .line 45
    move-result-object v7

    .line 46
    iget v9, v3, Landroid/app/Notification;->icon:I

    .line 47
    .line 48
    iget v10, v3, Landroid/app/Notification;->iconLevel:I

    .line 49
    .line 50
    invoke-virtual {v7, v9, v10}, Landroid/app/Notification$Builder;->setSmallIcon(II)Landroid/app/Notification$Builder;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    iget-object v9, v3, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 55
    .line 56
    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    iget-object v9, v3, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    .line 61
    .line 62
    const/4 v10, 0x0

    .line 63
    invoke-virtual {v7, v9, v10}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    .line 64
    .line 65
    .line 66
    move-result-object v7

    .line 67
    iget-object v9, v3, Landroid/app/Notification;->vibrate:[J

    .line 68
    .line 69
    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    .line 70
    .line 71
    .line 72
    move-result-object v7

    .line 73
    iget v9, v3, Landroid/app/Notification;->ledARGB:I

    .line 74
    .line 75
    iget v11, v3, Landroid/app/Notification;->ledOnMS:I

    .line 76
    .line 77
    iget v12, v3, Landroid/app/Notification;->ledOffMS:I

    .line 78
    .line 79
    invoke-virtual {v7, v9, v11, v12}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    .line 80
    .line 81
    .line 82
    move-result-object v7

    .line 83
    iget v9, v3, Landroid/app/Notification;->flags:I

    .line 84
    .line 85
    const/4 v11, 0x2

    .line 86
    and-int/2addr v9, v11

    .line 87
    const/4 v12, 0x0

    .line 88
    const/4 v13, 0x1

    .line 89
    if-eqz v9, :cond_0

    .line 90
    .line 91
    move v9, v13

    .line 92
    goto :goto_0

    .line 93
    :cond_0
    move v9, v12

    .line 94
    :goto_0
    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 95
    .line 96
    .line 97
    move-result-object v7

    .line 98
    iget v9, v3, Landroid/app/Notification;->flags:I

    .line 99
    .line 100
    and-int/lit8 v9, v9, 0x8

    .line 101
    .line 102
    if-eqz v9, :cond_1

    .line 103
    .line 104
    move v9, v13

    .line 105
    goto :goto_1

    .line 106
    :cond_1
    move v9, v12

    .line 107
    :goto_1
    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    .line 108
    .line 109
    .line 110
    move-result-object v7

    .line 111
    iget v9, v3, Landroid/app/Notification;->flags:I

    .line 112
    .line 113
    and-int/2addr v0, v9

    .line 114
    if-eqz v0, :cond_2

    .line 115
    .line 116
    move v0, v13

    .line 117
    goto :goto_2

    .line 118
    :cond_2
    move v0, v12

    .line 119
    :goto_2
    invoke-virtual {v7, v0}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    iget v7, v3, Landroid/app/Notification;->defaults:I

    .line 124
    .line 125
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    iget-object v7, v2, Luh0;->e:Ljava/lang/CharSequence;

    .line 130
    .line 131
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    iget-object v7, v2, Luh0;->f:Ljava/lang/CharSequence;

    .line 136
    .line 137
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    invoke-virtual {v0, v10}, Landroid/app/Notification$Builder;->setContentInfo(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    iget-object v7, v2, Luh0;->g:Landroid/app/PendingIntent;

    .line 146
    .line 147
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    iget-object v7, v3, Landroid/app/Notification;->deleteIntent:Landroid/app/PendingIntent;

    .line 152
    .line 153
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    iget v7, v3, Landroid/app/Notification;->flags:I

    .line 158
    .line 159
    and-int/lit16 v7, v7, 0x80

    .line 160
    .line 161
    if-eqz v7, :cond_3

    .line 162
    .line 163
    goto :goto_3

    .line 164
    :cond_3
    move v13, v12

    .line 165
    :goto_3
    invoke-virtual {v0, v10, v13}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    .line 166
    .line 167
    .line 168
    move-result-object v0

    .line 169
    invoke-virtual {v0, v12}, Landroid/app/Notification$Builder;->setNumber(I)Landroid/app/Notification$Builder;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    invoke-virtual {v0, v12, v12, v12}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 174
    .line 175
    .line 176
    invoke-virtual {v8, v10}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    .line 177
    .line 178
    .line 179
    invoke-virtual {v8, v10}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    invoke-virtual {v0, v12}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    .line 184
    .line 185
    .line 186
    move-result-object v0

    .line 187
    iget v7, v2, Luh0;->h:I

    .line 188
    .line 189
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    .line 190
    .line 191
    .line 192
    iget-object v7, v2, Luh0;->b:Ljava/util/ArrayList;

    .line 193
    .line 194
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 195
    .line 196
    .line 197
    move-result v8

    .line 198
    move v0, v12

    .line 199
    :goto_4
    const-string v13, "android.support.allowGeneratedReplies"

    .line 200
    .line 201
    if-ge v0, v8, :cond_13

    .line 202
    .line 203
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 204
    .line 205
    .line 206
    move-result-object v15

    .line 207
    add-int/lit8 v16, v0, 0x1

    .line 208
    .line 209
    check-cast v15, Lth0;

    .line 210
    .line 211
    iget-object v0, v15, Lth0;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 212
    .line 213
    if-nez v0, :cond_4

    .line 214
    .line 215
    iget v0, v15, Lth0;->e:I

    .line 216
    .line 217
    if-eqz v0, :cond_4

    .line 218
    .line 219
    invoke-static {v0}, Landroidx/core/graphics/drawable/IconCompat;->a(I)Landroidx/core/graphics/drawable/IconCompat;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    iput-object v0, v15, Lth0;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 224
    .line 225
    :cond_4
    iget-object v9, v15, Lth0;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 226
    .line 227
    move/from16 v17, v12

    .line 228
    .line 229
    iget-boolean v12, v15, Lth0;->c:Z

    .line 230
    .line 231
    iget-object v11, v15, Lth0;->a:Landroid/os/Bundle;

    .line 232
    .line 233
    move-object/from16 v18, v10

    .line 234
    .line 235
    new-instance v10, Landroid/app/Notification$Action$Builder;

    .line 236
    .line 237
    if-eqz v9, :cond_c

    .line 238
    .line 239
    const-string v14, "IconCompat"

    .line 240
    .line 241
    iget v0, v9, Landroidx/core/graphics/drawable/IconCompat;->a:I

    .line 242
    .line 243
    packed-switch v0, :pswitch_data_0

    .line 244
    .line 245
    .line 246
    :pswitch_0
    const-string v0, "Unknown type"

    .line 247
    .line 248
    invoke-static {v0}, Lw9;->i(Ljava/lang/String;)V

    .line 249
    .line 250
    .line 251
    throw v18

    .line 252
    :pswitch_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 253
    .line 254
    const/16 v14, 0x1e

    .line 255
    .line 256
    if-lt v0, v14, :cond_5

    .line 257
    .line 258
    invoke-virtual {v9}, Landroidx/core/graphics/drawable/IconCompat;->c()Landroid/net/Uri;

    .line 259
    .line 260
    .line 261
    move-result-object v0

    .line 262
    invoke-static {v0}, Ln1;->a(Landroid/net/Uri;)Landroid/graphics/drawable/Icon;

    .line 263
    .line 264
    .line 265
    move-result-object v0

    .line 266
    :goto_5
    move-object/from16 v19, v5

    .line 267
    .line 268
    :goto_6
    move-object/from16 v22, v6

    .line 269
    .line 270
    move-object/from16 v20, v7

    .line 271
    .line 272
    move/from16 v21, v8

    .line 273
    .line 274
    const/4 v6, 0x2

    .line 275
    goto/16 :goto_e

    .line 276
    .line 277
    :cond_5
    const-string v0, "Context is required to resolve the file uri of the icon: "

    .line 278
    .line 279
    invoke-virtual {v9}, Landroidx/core/graphics/drawable/IconCompat;->c()Landroid/net/Uri;

    .line 280
    .line 281
    .line 282
    move-result-object v1

    .line 283
    invoke-static {v1, v0}, Loy;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 284
    .line 285
    .line 286
    throw v18

    .line 287
    :pswitch_2
    iget-object v0, v9, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 288
    .line 289
    check-cast v0, Landroid/graphics/Bitmap;

    .line 290
    .line 291
    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithAdaptiveBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    .line 292
    .line 293
    .line 294
    move-result-object v0

    .line 295
    goto :goto_5

    .line 296
    :pswitch_3
    iget-object v0, v9, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 297
    .line 298
    check-cast v0, Ljava/lang/String;

    .line 299
    .line 300
    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithContentUri(Ljava/lang/String;)Landroid/graphics/drawable/Icon;

    .line 301
    .line 302
    .line 303
    move-result-object v0

    .line 304
    goto :goto_5

    .line 305
    :pswitch_4
    iget-object v0, v9, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 306
    .line 307
    check-cast v0, [B

    .line 308
    .line 309
    iget v14, v9, Landroidx/core/graphics/drawable/IconCompat;->e:I

    .line 310
    .line 311
    move-object/from16 v19, v5

    .line 312
    .line 313
    iget v5, v9, Landroidx/core/graphics/drawable/IconCompat;->f:I

    .line 314
    .line 315
    invoke-static {v0, v14, v5}, Landroid/graphics/drawable/Icon;->createWithData([BII)Landroid/graphics/drawable/Icon;

    .line 316
    .line 317
    .line 318
    move-result-object v0

    .line 319
    goto :goto_6

    .line 320
    :pswitch_5
    move-object/from16 v19, v5

    .line 321
    .line 322
    const/4 v5, -0x1

    .line 323
    if-ne v0, v5, :cond_7

    .line 324
    .line 325
    iget-object v0, v9, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 326
    .line 327
    const-string v5, "Unable to get icon package"

    .line 328
    .line 329
    move-object/from16 v20, v7

    .line 330
    .line 331
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 332
    .line 333
    move/from16 v21, v8

    .line 334
    .line 335
    const/16 v8, 0x1c

    .line 336
    .line 337
    if-lt v7, v8, :cond_6

    .line 338
    .line 339
    invoke-static {v0}, Lm4;->e(Ljava/lang/Object;)Ljava/lang/String;

    .line 340
    .line 341
    .line 342
    move-result-object v0

    .line 343
    move-object/from16 v22, v6

    .line 344
    .line 345
    :goto_7
    const/4 v6, 0x2

    .line 346
    goto :goto_d

    .line 347
    :cond_6
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 348
    .line 349
    .line 350
    move-result-object v7

    .line 351
    const-string v8, "getResPackage"
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3

    .line 352
    .line 353
    move-object/from16 v22, v6

    .line 354
    .line 355
    move-object/from16 v6, v18

    .line 356
    .line 357
    :try_start_1
    invoke-virtual {v7, v8, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 358
    .line 359
    .line 360
    move-result-object v7

    .line 361
    invoke-virtual {v7, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    .line 363
    .line 364
    move-result-object v0

    .line 365
    check-cast v0, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_0

    .line 366
    .line 367
    goto :goto_7

    .line 368
    :catch_0
    move-exception v0

    .line 369
    goto :goto_8

    .line 370
    :catch_1
    move-exception v0

    .line 371
    goto :goto_9

    .line 372
    :catch_2
    move-exception v0

    .line 373
    goto :goto_a

    .line 374
    :catch_3
    move-exception v0

    .line 375
    move-object/from16 v22, v6

    .line 376
    .line 377
    goto :goto_8

    .line 378
    :catch_4
    move-exception v0

    .line 379
    move-object/from16 v22, v6

    .line 380
    .line 381
    goto :goto_9

    .line 382
    :catch_5
    move-exception v0

    .line 383
    move-object/from16 v22, v6

    .line 384
    .line 385
    goto :goto_a

    .line 386
    :goto_8
    invoke-static {v14, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 387
    .line 388
    .line 389
    goto :goto_b

    .line 390
    :goto_9
    invoke-static {v14, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 391
    .line 392
    .line 393
    goto :goto_b

    .line 394
    :goto_a
    invoke-static {v14, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 395
    .line 396
    .line 397
    :goto_b
    const/4 v0, 0x0

    .line 398
    goto :goto_7

    .line 399
    :cond_7
    move-object/from16 v22, v6

    .line 400
    .line 401
    move-object/from16 v20, v7

    .line 402
    .line 403
    move/from16 v21, v8

    .line 404
    .line 405
    const/4 v6, 0x2

    .line 406
    if-ne v0, v6, :cond_a

    .line 407
    .line 408
    iget-object v0, v9, Landroidx/core/graphics/drawable/IconCompat;->j:Ljava/lang/String;

    .line 409
    .line 410
    if-eqz v0, :cond_9

    .line 411
    .line 412
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 413
    .line 414
    .line 415
    move-result v0

    .line 416
    if-eqz v0, :cond_8

    .line 417
    .line 418
    goto :goto_c

    .line 419
    :cond_8
    iget-object v0, v9, Landroidx/core/graphics/drawable/IconCompat;->j:Ljava/lang/String;

    .line 420
    .line 421
    goto :goto_d

    .line 422
    :cond_9
    :goto_c
    iget-object v0, v9, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 423
    .line 424
    check-cast v0, Ljava/lang/String;

    .line 425
    .line 426
    const-string v7, ":"

    .line 427
    .line 428
    invoke-virtual {v0, v7, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 429
    .line 430
    .line 431
    move-result-object v0

    .line 432
    aget-object v0, v0, v17

    .line 433
    .line 434
    :goto_d
    iget v5, v9, Landroidx/core/graphics/drawable/IconCompat;->e:I

    .line 435
    .line 436
    invoke-static {v0, v5}, Landroid/graphics/drawable/Icon;->createWithResource(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;

    .line 437
    .line 438
    .line 439
    move-result-object v0

    .line 440
    goto :goto_e

    .line 441
    :cond_a
    const-string v0, "called getResPackage() on "

    .line 442
    .line 443
    invoke-static {v9, v0}, Lyf0;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 444
    .line 445
    .line 446
    const/16 v18, 0x0

    .line 447
    .line 448
    throw v18

    .line 449
    :pswitch_6
    move-object/from16 v19, v5

    .line 450
    .line 451
    move-object/from16 v22, v6

    .line 452
    .line 453
    move-object/from16 v20, v7

    .line 454
    .line 455
    move/from16 v21, v8

    .line 456
    .line 457
    const/4 v6, 0x2

    .line 458
    iget-object v0, v9, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 459
    .line 460
    check-cast v0, Landroid/graphics/Bitmap;

    .line 461
    .line 462
    invoke-static {v0}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    .line 463
    .line 464
    .line 465
    move-result-object v0

    .line 466
    :goto_e
    iget-object v5, v9, Landroidx/core/graphics/drawable/IconCompat;->g:Landroid/content/res/ColorStateList;

    .line 467
    .line 468
    if-eqz v5, :cond_b

    .line 469
    .line 470
    invoke-virtual {v0, v5}, Landroid/graphics/drawable/Icon;->setTintList(Landroid/content/res/ColorStateList;)Landroid/graphics/drawable/Icon;

    .line 471
    .line 472
    .line 473
    :cond_b
    iget-object v5, v9, Landroidx/core/graphics/drawable/IconCompat;->h:Landroid/graphics/PorterDuff$Mode;

    .line 474
    .line 475
    sget-object v7, Landroidx/core/graphics/drawable/IconCompat;->k:Landroid/graphics/PorterDuff$Mode;

    .line 476
    .line 477
    if-eq v5, v7, :cond_d

    .line 478
    .line 479
    invoke-virtual {v0, v5}, Landroid/graphics/drawable/Icon;->setTintMode(Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Icon;

    .line 480
    .line 481
    .line 482
    goto :goto_f

    .line 483
    :pswitch_7
    move-object/from16 v19, v5

    .line 484
    .line 485
    move-object/from16 v22, v6

    .line 486
    .line 487
    move-object/from16 v20, v7

    .line 488
    .line 489
    move/from16 v21, v8

    .line 490
    .line 491
    const/4 v6, 0x2

    .line 492
    iget-object v0, v9, Landroidx/core/graphics/drawable/IconCompat;->b:Ljava/lang/Object;

    .line 493
    .line 494
    check-cast v0, Landroid/graphics/drawable/Icon;

    .line 495
    .line 496
    goto :goto_f

    .line 497
    :cond_c
    move-object/from16 v19, v5

    .line 498
    .line 499
    move-object/from16 v22, v6

    .line 500
    .line 501
    move-object/from16 v20, v7

    .line 502
    .line 503
    move/from16 v21, v8

    .line 504
    .line 505
    const/4 v6, 0x2

    .line 506
    const/4 v0, 0x0

    .line 507
    :cond_d
    :goto_f
    iget-object v5, v15, Lth0;->f:Ljava/lang/CharSequence;

    .line 508
    .line 509
    iget-object v7, v15, Lth0;->g:Landroid/app/PendingIntent;

    .line 510
    .line 511
    invoke-direct {v10, v0, v5, v7}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 512
    .line 513
    .line 514
    if-eqz v11, :cond_e

    .line 515
    .line 516
    new-instance v0, Landroid/os/Bundle;

    .line 517
    .line 518
    invoke-direct {v0, v11}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 519
    .line 520
    .line 521
    goto :goto_10

    .line 522
    :cond_e
    new-instance v0, Landroid/os/Bundle;

    .line 523
    .line 524
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 525
    .line 526
    .line 527
    :goto_10
    invoke-virtual {v0, v13, v12}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 528
    .line 529
    .line 530
    invoke-virtual {v10, v12}, Landroid/app/Notification$Action$Builder;->setAllowGeneratedReplies(Z)Landroid/app/Notification$Action$Builder;

    .line 531
    .line 532
    .line 533
    const-string v5, "android.support.action.semanticAction"

    .line 534
    .line 535
    move/from16 v7, v17

    .line 536
    .line 537
    invoke-virtual {v0, v5, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 538
    .line 539
    .line 540
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 541
    .line 542
    const/16 v8, 0x1c

    .line 543
    .line 544
    if-lt v5, v8, :cond_f

    .line 545
    .line 546
    invoke-static {v10}, Lm4;->o(Landroid/app/Notification$Action$Builder;)V

    .line 547
    .line 548
    .line 549
    :cond_f
    const/16 v7, 0x1d

    .line 550
    .line 551
    if-lt v5, v7, :cond_10

    .line 552
    .line 553
    invoke-static {v10}, Lw6;->l(Landroid/app/Notification$Action$Builder;)V

    .line 554
    .line 555
    .line 556
    :cond_10
    const/16 v7, 0x1f

    .line 557
    .line 558
    if-lt v5, v7, :cond_11

    .line 559
    .line 560
    invoke-static {v10}, Lj8;->d(Landroid/app/Notification$Action$Builder;)V

    .line 561
    .line 562
    .line 563
    :cond_11
    const/16 v7, 0x25

    .line 564
    .line 565
    if-lt v5, v7, :cond_12

    .line 566
    .line 567
    invoke-static {v10}, Lvh0;->a(Landroid/app/Notification$Action$Builder;)V

    .line 568
    .line 569
    .line 570
    invoke-static {v10}, Lvh0;->b(Landroid/app/Notification$Action$Builder;)V

    .line 571
    .line 572
    .line 573
    :cond_12
    const-string v5, "android.support.action.showsUserInterface"

    .line 574
    .line 575
    iget-boolean v7, v15, Lth0;->d:Z

    .line 576
    .line 577
    invoke-virtual {v0, v5, v7}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 578
    .line 579
    .line 580
    invoke-virtual {v10, v0}, Landroid/app/Notification$Action$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/Notification$Action$Builder;

    .line 581
    .line 582
    .line 583
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 584
    .line 585
    check-cast v0, Landroid/app/Notification$Builder;

    .line 586
    .line 587
    invoke-virtual {v10}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    .line 588
    .line 589
    .line 590
    move-result-object v5

    .line 591
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 592
    .line 593
    .line 594
    move v11, v6

    .line 595
    move/from16 v0, v16

    .line 596
    .line 597
    move-object/from16 v5, v19

    .line 598
    .line 599
    move-object/from16 v7, v20

    .line 600
    .line 601
    move/from16 v8, v21

    .line 602
    .line 603
    move-object/from16 v6, v22

    .line 604
    .line 605
    const/4 v10, 0x0

    .line 606
    const/4 v12, 0x0

    .line 607
    goto/16 :goto_4

    .line 608
    .line 609
    :cond_13
    move-object/from16 v19, v5

    .line 610
    .line 611
    move-object/from16 v22, v6

    .line 612
    .line 613
    iget-object v0, v2, Luh0;->l:Landroid/os/Bundle;

    .line 614
    .line 615
    if-eqz v0, :cond_14

    .line 616
    .line 617
    iget-object v5, v1, Lv6;->l:Ljava/lang/Object;

    .line 618
    .line 619
    check-cast v5, Landroid/os/Bundle;

    .line 620
    .line 621
    invoke-virtual {v5, v0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 622
    .line 623
    .line 624
    :cond_14
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 625
    .line 626
    check-cast v0, Landroid/app/Notification$Builder;

    .line 627
    .line 628
    iget-boolean v5, v2, Luh0;->i:Z

    .line 629
    .line 630
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 631
    .line 632
    .line 633
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 634
    .line 635
    check-cast v0, Landroid/app/Notification$Builder;

    .line 636
    .line 637
    iget-boolean v5, v2, Luh0;->k:Z

    .line 638
    .line 639
    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    .line 640
    .line 641
    .line 642
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 643
    .line 644
    check-cast v0, Landroid/app/Notification$Builder;

    .line 645
    .line 646
    const/4 v6, 0x0

    .line 647
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setGroup(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 648
    .line 649
    .line 650
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 651
    .line 652
    check-cast v0, Landroid/app/Notification$Builder;

    .line 653
    .line 654
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setSortKey(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 655
    .line 656
    .line 657
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 658
    .line 659
    check-cast v0, Landroid/app/Notification$Builder;

    .line 660
    .line 661
    const/4 v7, 0x0

    .line 662
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setGroupSummary(Z)Landroid/app/Notification$Builder;

    .line 663
    .line 664
    .line 665
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 666
    .line 667
    check-cast v0, Landroid/app/Notification$Builder;

    .line 668
    .line 669
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 670
    .line 671
    .line 672
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 673
    .line 674
    check-cast v0, Landroid/app/Notification$Builder;

    .line 675
    .line 676
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 677
    .line 678
    .line 679
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 680
    .line 681
    check-cast v0, Landroid/app/Notification$Builder;

    .line 682
    .line 683
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 684
    .line 685
    .line 686
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 687
    .line 688
    check-cast v0, Landroid/app/Notification$Builder;

    .line 689
    .line 690
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setPublicVersion(Landroid/app/Notification;)Landroid/app/Notification$Builder;

    .line 691
    .line 692
    .line 693
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 694
    .line 695
    check-cast v0, Landroid/app/Notification$Builder;

    .line 696
    .line 697
    iget-object v5, v3, Landroid/app/Notification;->sound:Landroid/net/Uri;

    .line 698
    .line 699
    iget-object v3, v3, Landroid/app/Notification;->audioAttributes:Landroid/media/AudioAttributes;

    .line 700
    .line 701
    invoke-virtual {v0, v5, v3}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)Landroid/app/Notification$Builder;

    .line 702
    .line 703
    .line 704
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 705
    .line 706
    const/16 v8, 0x1c

    .line 707
    .line 708
    if-ge v0, v8, :cond_19

    .line 709
    .line 710
    if-nez v19, :cond_15

    .line 711
    .line 712
    const/4 v0, 0x0

    .line 713
    goto :goto_11

    .line 714
    :cond_15
    new-instance v0, Ljava/util/ArrayList;

    .line 715
    .line 716
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->size()I

    .line 717
    .line 718
    .line 719
    move-result v3

    .line 720
    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 721
    .line 722
    .line 723
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 724
    .line 725
    .line 726
    move-result-object v3

    .line 727
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 728
    .line 729
    .line 730
    move-result v5

    .line 731
    if-nez v5, :cond_18

    .line 732
    .line 733
    :goto_11
    if-nez v0, :cond_16

    .line 734
    .line 735
    goto :goto_12

    .line 736
    :cond_16
    if-nez v4, :cond_17

    .line 737
    .line 738
    move-object v4, v0

    .line 739
    goto :goto_12

    .line 740
    :cond_17
    new-instance v3, Le7;

    .line 741
    .line 742
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 743
    .line 744
    .line 745
    move-result v5

    .line 746
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 747
    .line 748
    .line 749
    move-result v6

    .line 750
    add-int/2addr v6, v5

    .line 751
    invoke-direct {v3, v6}, Le7;-><init>(I)V

    .line 752
    .line 753
    .line 754
    invoke-virtual {v3, v0}, Le7;->addAll(Ljava/util/Collection;)Z

    .line 755
    .line 756
    .line 757
    invoke-virtual {v3, v4}, Le7;->addAll(Ljava/util/Collection;)Z

    .line 758
    .line 759
    .line 760
    new-instance v4, Ljava/util/ArrayList;

    .line 761
    .line 762
    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 763
    .line 764
    .line 765
    goto :goto_12

    .line 766
    :cond_18
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 767
    .line 768
    .line 769
    move-result-object v0

    .line 770
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 771
    .line 772
    .line 773
    invoke-static {}, Lky0;->a()V

    .line 774
    .line 775
    .line 776
    const/16 v18, 0x0

    .line 777
    .line 778
    throw v18

    .line 779
    :cond_19
    :goto_12
    if-eqz v4, :cond_1a

    .line 780
    .line 781
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 782
    .line 783
    .line 784
    move-result v0

    .line 785
    if-nez v0, :cond_1a

    .line 786
    .line 787
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 788
    .line 789
    .line 790
    move-result v0

    .line 791
    const/4 v3, 0x0

    .line 792
    :goto_13
    if-ge v3, v0, :cond_1a

    .line 793
    .line 794
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 795
    .line 796
    .line 797
    move-result-object v5

    .line 798
    add-int/lit8 v3, v3, 0x1

    .line 799
    .line 800
    check-cast v5, Ljava/lang/String;

    .line 801
    .line 802
    iget-object v6, v1, Lv6;->j:Ljava/lang/Object;

    .line 803
    .line 804
    check-cast v6, Landroid/app/Notification$Builder;

    .line 805
    .line 806
    invoke-virtual {v6, v5}, Landroid/app/Notification$Builder;->addPerson(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 807
    .line 808
    .line 809
    goto :goto_13

    .line 810
    :cond_1a
    invoke-virtual/range {v22 .. v22}, Ljava/util/ArrayList;->size()I

    .line 811
    .line 812
    .line 813
    move-result v0

    .line 814
    if-lez v0, :cond_22

    .line 815
    .line 816
    iget-object v0, v2, Luh0;->l:Landroid/os/Bundle;

    .line 817
    .line 818
    if-nez v0, :cond_1b

    .line 819
    .line 820
    new-instance v0, Landroid/os/Bundle;

    .line 821
    .line 822
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 823
    .line 824
    .line 825
    iput-object v0, v2, Luh0;->l:Landroid/os/Bundle;

    .line 826
    .line 827
    :cond_1b
    iget-object v0, v2, Luh0;->l:Landroid/os/Bundle;

    .line 828
    .line 829
    const-string v3, "android.car.EXTENSIONS"

    .line 830
    .line 831
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 832
    .line 833
    .line 834
    move-result-object v0

    .line 835
    if-nez v0, :cond_1c

    .line 836
    .line 837
    new-instance v0, Landroid/os/Bundle;

    .line 838
    .line 839
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 840
    .line 841
    .line 842
    :cond_1c
    new-instance v4, Landroid/os/Bundle;

    .line 843
    .line 844
    invoke-direct {v4, v0}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 845
    .line 846
    .line 847
    new-instance v5, Landroid/os/Bundle;

    .line 848
    .line 849
    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 850
    .line 851
    .line 852
    const/4 v6, 0x0

    .line 853
    :goto_14
    invoke-virtual/range {v22 .. v22}, Ljava/util/ArrayList;->size()I

    .line 854
    .line 855
    .line 856
    move-result v7

    .line 857
    if-ge v6, v7, :cond_20

    .line 858
    .line 859
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 860
    .line 861
    .line 862
    move-result-object v7

    .line 863
    move-object/from16 v8, v22

    .line 864
    .line 865
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 866
    .line 867
    .line 868
    move-result-object v9

    .line 869
    check-cast v9, Lth0;

    .line 870
    .line 871
    new-instance v10, Landroid/os/Bundle;

    .line 872
    .line 873
    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    .line 874
    .line 875
    .line 876
    iget-object v11, v9, Lth0;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 877
    .line 878
    if-nez v11, :cond_1d

    .line 879
    .line 880
    iget v11, v9, Lth0;->e:I

    .line 881
    .line 882
    if-eqz v11, :cond_1d

    .line 883
    .line 884
    invoke-static {v11}, Landroidx/core/graphics/drawable/IconCompat;->a(I)Landroidx/core/graphics/drawable/IconCompat;

    .line 885
    .line 886
    .line 887
    move-result-object v11

    .line 888
    iput-object v11, v9, Lth0;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 889
    .line 890
    :cond_1d
    iget-object v11, v9, Lth0;->b:Landroidx/core/graphics/drawable/IconCompat;

    .line 891
    .line 892
    iget-object v12, v9, Lth0;->a:Landroid/os/Bundle;

    .line 893
    .line 894
    if-eqz v11, :cond_1e

    .line 895
    .line 896
    invoke-virtual {v11}, Landroidx/core/graphics/drawable/IconCompat;->b()I

    .line 897
    .line 898
    .line 899
    move-result v11

    .line 900
    goto :goto_15

    .line 901
    :cond_1e
    const/4 v11, 0x0

    .line 902
    :goto_15
    const-string v14, "icon"

    .line 903
    .line 904
    invoke-virtual {v10, v14, v11}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 905
    .line 906
    .line 907
    const-string v11, "title"

    .line 908
    .line 909
    iget-object v14, v9, Lth0;->f:Ljava/lang/CharSequence;

    .line 910
    .line 911
    invoke-virtual {v10, v11, v14}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 912
    .line 913
    .line 914
    const-string v11, "actionIntent"

    .line 915
    .line 916
    iget-object v14, v9, Lth0;->g:Landroid/app/PendingIntent;

    .line 917
    .line 918
    invoke-virtual {v10, v11, v14}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 919
    .line 920
    .line 921
    if-eqz v12, :cond_1f

    .line 922
    .line 923
    new-instance v11, Landroid/os/Bundle;

    .line 924
    .line 925
    invoke-direct {v11, v12}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 926
    .line 927
    .line 928
    goto :goto_16

    .line 929
    :cond_1f
    new-instance v11, Landroid/os/Bundle;

    .line 930
    .line 931
    invoke-direct {v11}, Landroid/os/Bundle;-><init>()V

    .line 932
    .line 933
    .line 934
    :goto_16
    iget-boolean v12, v9, Lth0;->c:Z

    .line 935
    .line 936
    invoke-virtual {v11, v13, v12}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 937
    .line 938
    .line 939
    const-string v12, "extras"

    .line 940
    .line 941
    invoke-virtual {v10, v12, v11}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 942
    .line 943
    .line 944
    const-string v11, "remoteInputs"

    .line 945
    .line 946
    const/4 v12, 0x0

    .line 947
    invoke-virtual {v10, v11, v12}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    .line 948
    .line 949
    .line 950
    const-string v11, "showsUserInterface"

    .line 951
    .line 952
    iget-boolean v9, v9, Lth0;->d:Z

    .line 953
    .line 954
    invoke-virtual {v10, v11, v9}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 955
    .line 956
    .line 957
    const-string v9, "semanticAction"

    .line 958
    .line 959
    const/4 v11, 0x0

    .line 960
    invoke-virtual {v10, v9, v11}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 961
    .line 962
    .line 963
    invoke-virtual {v5, v7, v10}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 964
    .line 965
    .line 966
    add-int/lit8 v6, v6, 0x1

    .line 967
    .line 968
    move-object/from16 v22, v8

    .line 969
    .line 970
    goto :goto_14

    .line 971
    :cond_20
    const-string v6, "invisible_actions"

    .line 972
    .line 973
    invoke-virtual {v0, v6, v5}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 974
    .line 975
    .line 976
    invoke-virtual {v4, v6, v5}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 977
    .line 978
    .line 979
    iget-object v5, v2, Luh0;->l:Landroid/os/Bundle;

    .line 980
    .line 981
    if-nez v5, :cond_21

    .line 982
    .line 983
    new-instance v5, Landroid/os/Bundle;

    .line 984
    .line 985
    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 986
    .line 987
    .line 988
    iput-object v5, v2, Luh0;->l:Landroid/os/Bundle;

    .line 989
    .line 990
    :cond_21
    iget-object v5, v2, Luh0;->l:Landroid/os/Bundle;

    .line 991
    .line 992
    invoke-virtual {v5, v3, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 993
    .line 994
    .line 995
    iget-object v0, v1, Lv6;->l:Ljava/lang/Object;

    .line 996
    .line 997
    check-cast v0, Landroid/os/Bundle;

    .line 998
    .line 999
    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1000
    .line 1001
    .line 1002
    :cond_22
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 1003
    .line 1004
    check-cast v0, Landroid/app/Notification$Builder;

    .line 1005
    .line 1006
    iget-object v3, v2, Luh0;->l:Landroid/os/Bundle;

    .line 1007
    .line 1008
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    .line 1009
    .line 1010
    .line 1011
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 1012
    .line 1013
    check-cast v0, Landroid/app/Notification$Builder;

    .line 1014
    .line 1015
    const/4 v6, 0x0

    .line 1016
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setRemoteInputHistory([Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 1017
    .line 1018
    .line 1019
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 1020
    .line 1021
    check-cast v0, Landroid/app/Notification$Builder;

    .line 1022
    .line 1023
    const/4 v7, 0x0

    .line 1024
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setBadgeIconType(I)Landroid/app/Notification$Builder;

    .line 1025
    .line 1026
    .line 1027
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 1028
    .line 1029
    check-cast v0, Landroid/app/Notification$Builder;

    .line 1030
    .line 1031
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setSettingsText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 1032
    .line 1033
    .line 1034
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 1035
    .line 1036
    check-cast v0, Landroid/app/Notification$Builder;

    .line 1037
    .line 1038
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setShortcutId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 1039
    .line 1040
    .line 1041
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 1042
    .line 1043
    check-cast v0, Landroid/app/Notification$Builder;

    .line 1044
    .line 1045
    const-wide/16 v3, 0x0

    .line 1046
    .line 1047
    invoke-virtual {v0, v3, v4}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    .line 1048
    .line 1049
    .line 1050
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 1051
    .line 1052
    check-cast v0, Landroid/app/Notification$Builder;

    .line 1053
    .line 1054
    const/4 v7, 0x0

    .line 1055
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setGroupAlertBehavior(I)Landroid/app/Notification$Builder;

    .line 1056
    .line 1057
    .line 1058
    iget-object v0, v2, Luh0;->m:Ljava/lang/String;

    .line 1059
    .line 1060
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 1061
    .line 1062
    .line 1063
    move-result v0

    .line 1064
    if-nez v0, :cond_23

    .line 1065
    .line 1066
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 1067
    .line 1068
    check-cast v0, Landroid/app/Notification$Builder;

    .line 1069
    .line 1070
    const/4 v6, 0x0

    .line 1071
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;)Landroid/app/Notification$Builder;

    .line 1072
    .line 1073
    .line 1074
    move-result-object v0

    .line 1075
    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    .line 1076
    .line 1077
    .line 1078
    move-result-object v0

    .line 1079
    invoke-virtual {v0, v7, v7, v7}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    .line 1080
    .line 1081
    .line 1082
    move-result-object v0

    .line 1083
    invoke-virtual {v0, v6}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    .line 1084
    .line 1085
    .line 1086
    :cond_23
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1087
    .line 1088
    const/16 v8, 0x1c

    .line 1089
    .line 1090
    if-lt v0, v8, :cond_24

    .line 1091
    .line 1092
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 1093
    .line 1094
    .line 1095
    move-result-object v3

    .line 1096
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 1097
    .line 1098
    .line 1099
    move-result v4

    .line 1100
    if-nez v4, :cond_25

    .line 1101
    .line 1102
    :cond_24
    const/16 v7, 0x1d

    .line 1103
    .line 1104
    goto :goto_17

    .line 1105
    :cond_25
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1106
    .line 1107
    .line 1108
    move-result-object v0

    .line 1109
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1110
    .line 1111
    .line 1112
    invoke-static {}, Lky0;->a()V

    .line 1113
    .line 1114
    .line 1115
    const/16 v18, 0x0

    .line 1116
    .line 1117
    throw v18

    .line 1118
    :goto_17
    if-lt v0, v7, :cond_26

    .line 1119
    .line 1120
    iget-object v3, v1, Lv6;->j:Ljava/lang/Object;

    .line 1121
    .line 1122
    check-cast v3, Landroid/app/Notification$Builder;

    .line 1123
    .line 1124
    iget-boolean v2, v2, Luh0;->n:Z

    .line 1125
    .line 1126
    invoke-static {v3, v2}, Lw6;->i(Landroid/app/Notification$Builder;Z)V

    .line 1127
    .line 1128
    .line 1129
    iget-object v2, v1, Lv6;->j:Ljava/lang/Object;

    .line 1130
    .line 1131
    check-cast v2, Landroid/app/Notification$Builder;

    .line 1132
    .line 1133
    invoke-static {v2}, Lw6;->k(Landroid/app/Notification$Builder;)V

    .line 1134
    .line 1135
    .line 1136
    :cond_26
    const/16 v2, 0x24

    .line 1137
    .line 1138
    if-lt v0, v2, :cond_27

    .line 1139
    .line 1140
    iget-object v0, v1, Lv6;->j:Ljava/lang/Object;

    .line 1141
    .line 1142
    check-cast v0, Landroid/app/Notification$Builder;

    .line 1143
    .line 1144
    invoke-static {v0}, Lq1;->e(Landroid/app/Notification$Builder;)V

    .line 1145
    .line 1146
    .line 1147
    :cond_27
    return-void

    .line 1148
    nop

    .line 1149
    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public constructor <init>(Lun;Lsk0;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Lv6;->c:I

    .line 1224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    .line 1225
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lv6;->j:Ljava/lang/Object;

    .line 1226
    iput-object p2, p0, Lv6;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>([Lf9;)V
    .locals 5

    const/4 v0, 0x7

    iput v0, p0, Lv6;->c:I

    .line 1189
    new-instance v0, Lus0;

    invoke-direct {v0}, Lus0;-><init>()V

    new-instance v1, Ljt0;

    .line 1190
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1191
    iput v2, v1, Ljt0;->c:F

    .line 1192
    iput v2, v1, Ljt0;->d:F

    .line 1193
    sget-object v2, Lb9;->e:Lb9;

    iput-object v2, v1, Ljt0;->e:Lb9;

    .line 1194
    iput-object v2, v1, Ljt0;->f:Lb9;

    .line 1195
    iput-object v2, v1, Ljt0;->g:Lb9;

    .line 1196
    iput-object v2, v1, Ljt0;->h:Lb9;

    .line 1197
    sget-object v2, Lf9;->a:Ljava/nio/ByteBuffer;

    iput-object v2, v1, Ljt0;->k:Ljava/nio/ByteBuffer;

    .line 1198
    iput-object v2, v1, Ljt0;->l:Ljava/nio/ByteBuffer;

    const/4 v2, -0x1

    .line 1199
    iput v2, v1, Ljt0;->b:I

    .line 1200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1201
    array-length v2, p1

    add-int/lit8 v2, v2, 0x2

    new-array v2, v2, [Lf9;

    iput-object v2, p0, Lv6;->j:Ljava/lang/Object;

    .line 1202
    array-length v3, p1

    const/4 v4, 0x0

    invoke-static {p1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1203
    iput-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 1204
    iput-object v1, p0, Lv6;->l:Ljava/lang/Object;

    .line 1205
    array-length p0, p1

    aput-object v0, v2, p0

    .line 1206
    array-length p0, p1

    add-int/lit8 p0, p0, 0x1

    aput-object v1, v2, p0

    return-void
.end method

.method public static C()V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedClassVersionError;

    .line 9
    .line 10
    const-string v1, "This function can only be used for API Level < 29."

    .line 11
    .line 12
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedClassVersionError;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    throw v0
.end method

.method public static s(Landroid/content/Context;)Lv6;
    .locals 2

    .line 1
    sget-object v0, Lv6;->m:Lv6;

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    sget-object v0, Lv6;->n:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v0

    .line 8
    :try_start_0
    sget-object v1, Lv6;->m:Lv6;

    .line 9
    .line 10
    if-nez v1, :cond_0

    .line 11
    .line 12
    new-instance v1, Lv6;

    .line 13
    .line 14
    invoke-direct {v1, p0}, Lv6;-><init>(Landroid/content/Context;)V

    .line 15
    .line 16
    .line 17
    sput-object v1, Lv6;->m:Lv6;

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :catchall_0
    move-exception p0

    .line 21
    goto :goto_1

    .line 22
    :cond_0
    :goto_0
    monitor-exit v0

    .line 23
    goto :goto_2

    .line 24
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    throw p0

    .line 26
    :cond_1
    :goto_2
    sget-object p0, Lv6;->m:Lv6;

    .line 27
    .line 28
    return-object p0
.end method

.method public static y(Landroid/content/Context;Landroid/util/AttributeSet;[II)Lv6;
    .locals 2

    .line 1
    new-instance v0, Lv6;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, p1, p2, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    invoke-direct {v0, p0, p1}, Lv6;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 9
    .line 10
    .line 11
    return-object v0
.end method


# virtual methods
.method public A(Ld51;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lqw0;

    .line 4
    .line 5
    iget-object p0, p0, Lqw0;->b:Ljava/util/ArrayList;

    .line 6
    .line 7
    iget-object p1, p1, Ld51;->a:Lc51;

    .line 8
    .line 9
    invoke-virtual {p1}, Lc51;->d()I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    and-int/lit16 p1, p1, 0x207

    .line 14
    .line 15
    if-eqz p1, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    add-int/lit8 p1, p1, -0x1

    .line 22
    .line 23
    :goto_0
    if-ltz p1, :cond_0

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Lam0;

    .line 30
    .line 31
    iget v1, v0, Lam0;->c:I

    .line 32
    .line 33
    add-int/lit8 v1, v1, 0x1

    .line 34
    .line 35
    iput v1, v0, Lam0;->c:I

    .line 36
    .line 37
    add-int/lit8 p1, p1, -0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    return-void
.end method

.method public B(Ly51;Ljava/util/List;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lqw0;

    .line 4
    .line 5
    iget-object v0, v0, Lqw0;->b:Ljava/util/ArrayList;

    .line 6
    .line 7
    new-instance v1, Landroid/graphics/RectF;

    .line 8
    .line 9
    const/high16 v2, 0x3f800000    # 1.0f

    .line 10
    .line 11
    invoke-direct {v1, v2, v2, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 12
    .line 13
    .line 14
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    add-int/lit8 v2, v2, -0x1

    .line 19
    .line 20
    :goto_0
    if-ltz v2, :cond_4

    .line 21
    .line 22
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    check-cast v3, Ld51;

    .line 27
    .line 28
    iget-object v4, p0, Lv6;->j:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v4, Ljava/util/HashMap;

    .line 31
    .line 32
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    check-cast v4, Ljava/lang/Integer;

    .line 37
    .line 38
    if-eqz v4, :cond_3

    .line 39
    .line 40
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    iget-object v3, v3, Ld51;->a:Lc51;

    .line 45
    .line 46
    invoke-virtual {v3}, Lc51;->a()F

    .line 47
    .line 48
    .line 49
    move-result v3

    .line 50
    and-int/lit8 v5, v4, 0x1

    .line 51
    .line 52
    if-eqz v5, :cond_0

    .line 53
    .line 54
    iput v3, v1, Landroid/graphics/RectF;->left:F

    .line 55
    .line 56
    :cond_0
    and-int/lit8 v5, v4, 0x2

    .line 57
    .line 58
    if-eqz v5, :cond_1

    .line 59
    .line 60
    iput v3, v1, Landroid/graphics/RectF;->top:F

    .line 61
    .line 62
    :cond_1
    and-int/lit8 v5, v4, 0x4

    .line 63
    .line 64
    if-eqz v5, :cond_2

    .line 65
    .line 66
    iput v3, v1, Landroid/graphics/RectF;->right:F

    .line 67
    .line 68
    :cond_2
    and-int/lit8 v4, v4, 0x8

    .line 69
    .line 70
    if-eqz v4, :cond_3

    .line 71
    .line 72
    iput v3, v1, Landroid/graphics/RectF;->bottom:F

    .line 73
    .line 74
    :cond_3
    add-int/lit8 v2, v2, -0x1

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_4
    const/16 p0, 0x207

    .line 78
    .line 79
    iget-object p2, p1, Ly51;->a:Lv51;

    .line 80
    .line 81
    invoke-virtual {p2, p0}, Lv51;->h(I)Ll50;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    const/16 p2, 0x40

    .line 86
    .line 87
    iget-object p1, p1, Ly51;->a:Lv51;

    .line 88
    .line 89
    invoke-virtual {p1, p2}, Lv51;->h(I)Ll50;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    invoke-static {p0, p1}, Ll50;->b(Ll50;Ll50;)Ll50;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 97
    .line 98
    .line 99
    move-result p0

    .line 100
    add-int/lit8 p0, p0, -0x1

    .line 101
    .line 102
    :goto_1
    if-ltz p0, :cond_6

    .line 103
    .line 104
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    check-cast p1, Lam0;

    .line 109
    .line 110
    iget-object p1, p1, Lam0;->a:Ljava/util/ArrayList;

    .line 111
    .line 112
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 113
    .line 114
    .line 115
    move-result p2

    .line 116
    add-int/lit8 p2, p2, -0x1

    .line 117
    .line 118
    if-gez p2, :cond_5

    .line 119
    .line 120
    add-int/lit8 p0, p0, -0x1

    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_5
    invoke-static {p2, p1}, Lqt0;->g(ILjava/util/ArrayList;)Ljava/lang/ClassCastException;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    throw p0

    .line 128
    :cond_6
    return-void
.end method

.method public D()V
    .locals 0

    .line 1
    iget-object p0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/content/res/TypedArray;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public E(Lk20;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lho0;

    .line 4
    .line 5
    iget-object p0, p0, Lv6;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lp80;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-virtual {p0, v1}, Lp80;->a(Z)V

    .line 13
    .line 14
    .line 15
    :cond_0
    if-eqz p1, :cond_1

    .line 16
    .line 17
    new-instance p0, Lua;

    .line 18
    .line 19
    const/16 v1, 0xa

    .line 20
    .line 21
    invoke-direct {p0, p1, v1}, Lua;-><init>(Ljava/lang/Object;I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p0}, Lho0;->execute(Ljava/lang/Runnable;)V

    .line 25
    .line 26
    .line 27
    :cond_1
    iget-object p0, v0, Lho0;->k:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast p0, Loy;

    .line 30
    .line 31
    iget-object p1, v0, Lho0;->j:Ljava/util/concurrent/Executor;

    .line 32
    .line 33
    invoke-virtual {p0, p1}, Loy;->accept(Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public F(Lw3;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, Lsk0;

    .line 10
    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Lun;

    .line 17
    .line 18
    iget-object p0, p0, Lun;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 19
    .line 20
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Ltn;

    .line 25
    .line 26
    if-eqz p0, :cond_0

    .line 27
    .line 28
    monitor-enter p0

    .line 29
    :try_start_0
    iget p1, p0, Ltn;->d:I

    .line 30
    .line 31
    add-int/lit8 p1, p1, -0x1

    .line 32
    .line 33
    iput p1, p0, Ltn;->d:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    .line 35
    monitor-exit p0

    .line 36
    return-void

    .line 37
    :catchall_0
    move-exception p1

    .line 38
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    throw p1

    .line 40
    :cond_0
    return-void
.end method

.method public G(Lkb;IZ)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    iget-object v3, v0, Lv6;->k:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v3, Lib;

    .line 10
    .line 11
    new-instance v4, Landroid/content/ComponentName;

    .line 12
    .line 13
    iget-object v5, v0, Lv6;->l:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v5, Landroid/content/Context;

    .line 16
    .line 17
    const-class v6, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/JobInfoSchedulerService;

    .line 18
    .line 19
    invoke-direct {v4, v5, v6}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 20
    .line 21
    .line 22
    const-string v6, "jobscheduler"

    .line 23
    .line 24
    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    check-cast v6, Landroid/app/job/JobScheduler;

    .line 29
    .line 30
    new-instance v7, Ljava/util/zip/Adler32;

    .line 31
    .line 32
    invoke-direct {v7}, Ljava/util/zip/Adler32;-><init>()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v5

    .line 39
    const-string v8, "UTF-8"

    .line 40
    .line 41
    invoke-static {v8}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 42
    .line 43
    .line 44
    move-result-object v9

    .line 45
    invoke-virtual {v5, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    invoke-virtual {v7, v5}, Ljava/util/zip/Adler32;->update([B)V

    .line 50
    .line 51
    .line 52
    iget-object v5, v1, Lkb;->a:Ljava/lang/String;

    .line 53
    .line 54
    invoke-static {v8}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 55
    .line 56
    .line 57
    move-result-object v8

    .line 58
    invoke-virtual {v5, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 59
    .line 60
    .line 61
    move-result-object v8

    .line 62
    invoke-virtual {v7, v8}, Ljava/util/zip/Adler32;->update([B)V

    .line 63
    .line 64
    .line 65
    const/4 v8, 0x4

    .line 66
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 67
    .line 68
    .line 69
    move-result-object v8

    .line 70
    iget-object v9, v1, Lkb;->c:Lfl0;

    .line 71
    .line 72
    invoke-static {v9}, Lgl0;->a(Lfl0;)I

    .line 73
    .line 74
    .line 75
    move-result v10

    .line 76
    invoke-virtual {v8, v10}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 77
    .line 78
    .line 79
    move-result-object v8

    .line 80
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    .line 81
    .line 82
    .line 83
    move-result-object v8

    .line 84
    invoke-virtual {v7, v8}, Ljava/util/zip/Adler32;->update([B)V

    .line 85
    .line 86
    .line 87
    iget-object v8, v1, Lkb;->b:[B

    .line 88
    .line 89
    if-eqz v8, :cond_0

    .line 90
    .line 91
    invoke-virtual {v7, v8}, Ljava/util/zip/Adler32;->update([B)V

    .line 92
    .line 93
    .line 94
    :cond_0
    invoke-virtual {v7}, Ljava/util/zip/Adler32;->getValue()J

    .line 95
    .line 96
    .line 97
    move-result-wide v10

    .line 98
    long-to-int v7, v10

    .line 99
    const-string v10, "JobInfoScheduler"

    .line 100
    .line 101
    const-string v11, "attemptNumber"

    .line 102
    .line 103
    if-nez p3, :cond_2

    .line 104
    .line 105
    invoke-virtual {v6}, Landroid/app/job/JobScheduler;->getAllPendingJobs()Ljava/util/List;

    .line 106
    .line 107
    .line 108
    move-result-object v12

    .line 109
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 110
    .line 111
    .line 112
    move-result-object v12

    .line 113
    :cond_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 114
    .line 115
    .line 116
    move-result v13

    .line 117
    if-eqz v13, :cond_2

    .line 118
    .line 119
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v13

    .line 123
    check-cast v13, Landroid/app/job/JobInfo;

    .line 124
    .line 125
    invoke-virtual {v13}, Landroid/app/job/JobInfo;->getExtras()Landroid/os/PersistableBundle;

    .line 126
    .line 127
    .line 128
    move-result-object v14

    .line 129
    invoke-virtual {v14, v11}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 130
    .line 131
    .line 132
    move-result v14

    .line 133
    invoke-virtual {v13}, Landroid/app/job/JobInfo;->getId()I

    .line 134
    .line 135
    .line 136
    move-result v13

    .line 137
    if-ne v13, v7, :cond_1

    .line 138
    .line 139
    if-lt v14, v2, :cond_2

    .line 140
    .line 141
    const-string v0, "Upload for context %s is already scheduled. Returning..."

    .line 142
    .line 143
    invoke-static {v1, v10, v0}, Lq22;->a(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    return-void

    .line 147
    :cond_2
    iget-object v0, v0, Lv6;->j:Ljava/lang/Object;

    .line 148
    .line 149
    check-cast v0, Lfq0;

    .line 150
    .line 151
    invoke-virtual {v0}, Lfq0;->b()Landroid/database/sqlite/SQLiteDatabase;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    invoke-static {v9}, Lgl0;->a(Lfl0;)I

    .line 156
    .line 157
    .line 158
    move-result v12

    .line 159
    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v12

    .line 163
    filled-new-array {v5, v12}, [Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v12

    .line 167
    const-string v13, "SELECT next_request_ms FROM transport_contexts WHERE backend_name = ? and priority = ?"

    .line 168
    .line 169
    invoke-virtual {v0, v13, v12}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 170
    .line 171
    .line 172
    move-result-object v12

    .line 173
    :try_start_0
    invoke-interface {v12}, Landroid/database/Cursor;->moveToNext()Z

    .line 174
    .line 175
    .line 176
    move-result v0

    .line 177
    const/4 v13, 0x0

    .line 178
    if-eqz v0, :cond_3

    .line 179
    .line 180
    invoke-interface {v12, v13}, Landroid/database/Cursor;->getLong(I)J

    .line 181
    .line 182
    .line 183
    move-result-wide v14

    .line 184
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    goto :goto_0

    .line 189
    :cond_3
    const-wide/16 v14, 0x0

    .line 190
    .line 191
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 192
    .line 193
    .line 194
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    :goto_0
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 199
    .line 200
    .line 201
    move-result-wide v14

    .line 202
    new-instance v12, Landroid/app/job/JobInfo$Builder;

    .line 203
    .line 204
    invoke-direct {v12, v7, v4}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 205
    .line 206
    .line 207
    move-object v4, v6

    .line 208
    move/from16 v16, v7

    .line 209
    .line 210
    invoke-virtual {v3, v9, v14, v15, v2}, Lib;->a(Lfl0;JI)J

    .line 211
    .line 212
    .line 213
    move-result-wide v6

    .line 214
    invoke-virtual {v12, v6, v7}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    .line 215
    .line 216
    .line 217
    iget-object v6, v3, Lib;->b:Ljava/util/HashMap;

    .line 218
    .line 219
    invoke-virtual {v6, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object v6

    .line 223
    check-cast v6, Ljb;

    .line 224
    .line 225
    iget-object v6, v6, Ljb;->c:Ljava/util/Set;

    .line 226
    .line 227
    sget-object v7, Lzq0;->c:Lzq0;

    .line 228
    .line 229
    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result v7

    .line 233
    const/4 v13, 0x1

    .line 234
    if-eqz v7, :cond_4

    .line 235
    .line 236
    const/4 v7, 0x2

    .line 237
    invoke-virtual {v12, v7}, Landroid/app/job/JobInfo$Builder;->setRequiredNetworkType(I)Landroid/app/job/JobInfo$Builder;

    .line 238
    .line 239
    .line 240
    goto :goto_1

    .line 241
    :cond_4
    invoke-virtual {v12, v13}, Landroid/app/job/JobInfo$Builder;->setRequiredNetworkType(I)Landroid/app/job/JobInfo$Builder;

    .line 242
    .line 243
    .line 244
    :goto_1
    sget-object v7, Lzq0;->k:Lzq0;

    .line 245
    .line 246
    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    move-result v7

    .line 250
    if-eqz v7, :cond_5

    .line 251
    .line 252
    invoke-virtual {v12, v13}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    .line 253
    .line 254
    .line 255
    :cond_5
    sget-object v7, Lzq0;->j:Lzq0;

    .line 256
    .line 257
    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 258
    .line 259
    .line 260
    move-result v6

    .line 261
    if-eqz v6, :cond_6

    .line 262
    .line 263
    invoke-virtual {v12, v13}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    .line 264
    .line 265
    .line 266
    :cond_6
    new-instance v6, Landroid/os/PersistableBundle;

    .line 267
    .line 268
    invoke-direct {v6}, Landroid/os/PersistableBundle;-><init>()V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v6, v11, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 272
    .line 273
    .line 274
    const-string v7, "backendName"

    .line 275
    .line 276
    invoke-virtual {v6, v7, v5}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    .line 278
    .line 279
    const-string v5, "priority"

    .line 280
    .line 281
    invoke-static {v9}, Lgl0;->a(Lfl0;)I

    .line 282
    .line 283
    .line 284
    move-result v7

    .line 285
    invoke-virtual {v6, v5, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 286
    .line 287
    .line 288
    if-eqz v8, :cond_7

    .line 289
    .line 290
    const-string v5, "extras"

    .line 291
    .line 292
    const/4 v7, 0x0

    .line 293
    invoke-static {v8, v7}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v7

    .line 297
    invoke-virtual {v6, v5, v7}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    :cond_7
    invoke-virtual {v12, v6}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 301
    .line 302
    .line 303
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 304
    .line 305
    .line 306
    move-result-object v5

    .line 307
    invoke-virtual {v3, v9, v14, v15, v2}, Lib;->a(Lfl0;JI)J

    .line 308
    .line 309
    .line 310
    move-result-wide v6

    .line 311
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 312
    .line 313
    .line 314
    move-result-object v3

    .line 315
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 316
    .line 317
    .line 318
    move-result-object v2

    .line 319
    filled-new-array {v1, v5, v3, v0, v2}, [Ljava/lang/Object;

    .line 320
    .line 321
    .line 322
    move-result-object v0

    .line 323
    const-string v1, "TransportRuntime."

    .line 324
    .line 325
    invoke-virtual {v1, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v1

    .line 329
    const-string v2, "Scheduling upload for context %s with jobId=%d in %dms(Backend next call timestamp %d). Attempt %d"

    .line 330
    .line 331
    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object v0

    .line 335
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    .line 337
    .line 338
    invoke-virtual {v12}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 339
    .line 340
    .line 341
    move-result-object v0

    .line 342
    invoke-virtual {v4, v0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    .line 343
    .line 344
    .line 345
    return-void

    .line 346
    :catchall_0
    move-exception v0

    .line 347
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    .line 348
    .line 349
    .line 350
    throw v0
.end method

.method public H(Lq80;Lo80;I)V
    .locals 8

    .line 1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 2
    .line 3
    .line 4
    move-result-object v2

    .line 5
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 10
    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v6

    .line 15
    new-instance v0, Lp80;

    .line 16
    .line 17
    move-object v1, p0

    .line 18
    move-object v3, p1

    .line 19
    move-object v4, p2

    .line 20
    move v5, p3

    .line 21
    invoke-direct/range {v0 .. v7}, Lp80;-><init>(Lv6;Landroid/os/Looper;Lq80;Lo80;IJ)V

    .line 22
    .line 23
    .line 24
    iget-object p0, v1, Lv6;->k:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p0, Lp80;

    .line 27
    .line 28
    if-nez p0, :cond_0

    .line 29
    .line 30
    const/4 p0, 0x1

    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const/4 p0, 0x0

    .line 33
    :goto_0
    invoke-static {p0}, Lza2;->p(Z)V

    .line 34
    .line 35
    .line 36
    iput-object v0, v1, Lv6;->k:Ljava/lang/Object;

    .line 37
    .line 38
    invoke-virtual {v0}, Lp80;->b()V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public a(J)I
    .locals 1

    .line 1
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, [J

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    invoke-static {p0, p1, p2, v0}, Lb11;->b([JJZ)I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    array-length p0, p0

    .line 11
    if-ge p1, p0, :cond_0

    .line 12
    .line 13
    return p1

    .line 14
    :cond_0
    const/4 p0, -0x1

    .line 15
    return p0
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lv6;->c:I

    .line 4
    .line 5
    const-string v2, "bytes"

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const/4 v4, 0x1

    .line 9
    const/4 v5, 0x0

    .line 10
    packed-switch v1, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    iget-object v1, v0, Lv6;->j:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Lfq0;

    .line 16
    .line 17
    iget-object v6, v0, Lv6;->k:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v6, Lkb;

    .line 20
    .line 21
    iget-object v0, v0, Lv6;->l:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v0, Lbb;

    .line 24
    .line 25
    iget-object v7, v0, Lbb;->c:Lts;

    .line 26
    .line 27
    move-object/from16 v8, p1

    .line 28
    .line 29
    check-cast v8, Landroid/database/sqlite/SQLiteDatabase;

    .line 30
    .line 31
    sget-object v9, Lfq0;->m:Lws;

    .line 32
    .line 33
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 34
    .line 35
    .line 36
    move-result-object v9

    .line 37
    invoke-virtual {v1}, Lfq0;->b()Landroid/database/sqlite/SQLiteDatabase;

    .line 38
    .line 39
    .line 40
    move-result-object v10

    .line 41
    const-string v11, "PRAGMA page_count"

    .line 42
    .line 43
    invoke-virtual {v10, v11}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 44
    .line 45
    .line 46
    move-result-object v10

    .line 47
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteStatement;->simpleQueryForLong()J

    .line 48
    .line 49
    .line 50
    move-result-wide v10

    .line 51
    invoke-virtual {v1}, Lfq0;->b()Landroid/database/sqlite/SQLiteDatabase;

    .line 52
    .line 53
    .line 54
    move-result-object v12

    .line 55
    const-string v13, "PRAGMA page_size"

    .line 56
    .line 57
    invoke-virtual {v12, v13}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    .line 58
    .line 59
    .line 60
    move-result-object v12

    .line 61
    invoke-virtual {v12}, Landroid/database/sqlite/SQLiteStatement;->simpleQueryForLong()J

    .line 62
    .line 63
    .line 64
    move-result-wide v12

    .line 65
    mul-long/2addr v12, v10

    .line 66
    iget-object v1, v1, Lfq0;->l:Lcb;

    .line 67
    .line 68
    iget-wide v10, v1, Lcb;->a:J

    .line 69
    .line 70
    cmp-long v10, v12, v10

    .line 71
    .line 72
    if-ltz v10, :cond_0

    .line 73
    .line 74
    const-wide/16 v0, -0x1

    .line 75
    .line 76
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    goto/16 :goto_5

    .line 81
    .line 82
    :cond_0
    invoke-static {v8, v6}, Lfq0;->c(Landroid/database/sqlite/SQLiteDatabase;Lkb;)Ljava/lang/Long;

    .line 83
    .line 84
    .line 85
    move-result-object v10

    .line 86
    if-eqz v10, :cond_1

    .line 87
    .line 88
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    .line 89
    .line 90
    .line 91
    move-result-wide v10

    .line 92
    goto :goto_0

    .line 93
    :cond_1
    new-instance v10, Landroid/content/ContentValues;

    .line 94
    .line 95
    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V

    .line 96
    .line 97
    .line 98
    const-string v11, "backend_name"

    .line 99
    .line 100
    iget-object v12, v6, Lkb;->a:Ljava/lang/String;

    .line 101
    .line 102
    invoke-virtual {v10, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    iget-object v11, v6, Lkb;->c:Lfl0;

    .line 106
    .line 107
    invoke-static {v11}, Lgl0;->a(Lfl0;)I

    .line 108
    .line 109
    .line 110
    move-result v11

    .line 111
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 112
    .line 113
    .line 114
    move-result-object v11

    .line 115
    const-string v12, "priority"

    .line 116
    .line 117
    invoke-virtual {v10, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 118
    .line 119
    .line 120
    const-string v11, "next_request_ms"

    .line 121
    .line 122
    invoke-virtual {v10, v11, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 123
    .line 124
    .line 125
    iget-object v6, v6, Lkb;->b:[B

    .line 126
    .line 127
    if-eqz v6, :cond_2

    .line 128
    .line 129
    const-string v11, "extras"

    .line 130
    .line 131
    invoke-static {v6, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v6

    .line 135
    invoke-virtual {v10, v11, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    :cond_2
    const-string v6, "transport_contexts"

    .line 139
    .line 140
    invoke-virtual {v8, v6, v5, v10}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 141
    .line 142
    .line 143
    move-result-wide v10

    .line 144
    :goto_0
    iget v1, v1, Lcb;->e:I

    .line 145
    .line 146
    iget-object v6, v7, Lts;->b:[B

    .line 147
    .line 148
    array-length v12, v6

    .line 149
    if-gt v12, v1, :cond_3

    .line 150
    .line 151
    move v12, v4

    .line 152
    goto :goto_1

    .line 153
    :cond_3
    move v12, v3

    .line 154
    :goto_1
    new-instance v13, Landroid/content/ContentValues;

    .line 155
    .line 156
    invoke-direct {v13}, Landroid/content/ContentValues;-><init>()V

    .line 157
    .line 158
    .line 159
    const-string v14, "context_id"

    .line 160
    .line 161
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 162
    .line 163
    .line 164
    move-result-object v10

    .line 165
    invoke-virtual {v13, v14, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 166
    .line 167
    .line 168
    const-string v10, "transport_name"

    .line 169
    .line 170
    iget-object v11, v0, Lbb;->a:Ljava/lang/String;

    .line 171
    .line 172
    invoke-virtual {v13, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    iget-wide v10, v0, Lbb;->d:J

    .line 176
    .line 177
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 178
    .line 179
    .line 180
    move-result-object v10

    .line 181
    const-string v11, "timestamp_ms"

    .line 182
    .line 183
    invoke-virtual {v13, v11, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 184
    .line 185
    .line 186
    iget-wide v10, v0, Lbb;->e:J

    .line 187
    .line 188
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 189
    .line 190
    .line 191
    move-result-object v10

    .line 192
    const-string v11, "uptime_ms"

    .line 193
    .line 194
    invoke-virtual {v13, v11, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 195
    .line 196
    .line 197
    iget-object v7, v7, Lts;->a:Lws;

    .line 198
    .line 199
    iget-object v7, v7, Lws;->a:Ljava/lang/String;

    .line 200
    .line 201
    const-string v10, "payload_encoding"

    .line 202
    .line 203
    invoke-virtual {v13, v10, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    const-string v7, "code"

    .line 207
    .line 208
    iget-object v10, v0, Lbb;->b:Ljava/lang/Integer;

    .line 209
    .line 210
    invoke-virtual {v13, v7, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 211
    .line 212
    .line 213
    const-string v7, "num_attempts"

    .line 214
    .line 215
    invoke-virtual {v13, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 216
    .line 217
    .line 218
    const-string v7, "inline"

    .line 219
    .line 220
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 221
    .line 222
    .line 223
    move-result-object v9

    .line 224
    invoke-virtual {v13, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 225
    .line 226
    .line 227
    if-eqz v12, :cond_4

    .line 228
    .line 229
    move-object v3, v6

    .line 230
    goto :goto_2

    .line 231
    :cond_4
    new-array v3, v3, [B

    .line 232
    .line 233
    :goto_2
    const-string v7, "payload"

    .line 234
    .line 235
    invoke-virtual {v13, v7, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 236
    .line 237
    .line 238
    const-string v3, "events"

    .line 239
    .line 240
    invoke-virtual {v8, v3, v5, v13}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 241
    .line 242
    .line 243
    move-result-wide v9

    .line 244
    const-string v3, "event_id"

    .line 245
    .line 246
    if-nez v12, :cond_5

    .line 247
    .line 248
    array-length v7, v6

    .line 249
    int-to-double v11, v7

    .line 250
    int-to-double v13, v1

    .line 251
    div-double/2addr v11, v13

    .line 252
    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    .line 253
    .line 254
    .line 255
    move-result-wide v11

    .line 256
    double-to-int v7, v11

    .line 257
    :goto_3
    if-gt v4, v7, :cond_5

    .line 258
    .line 259
    add-int/lit8 v11, v4, -0x1

    .line 260
    .line 261
    mul-int/2addr v11, v1

    .line 262
    mul-int v12, v4, v1

    .line 263
    .line 264
    array-length v13, v6

    .line 265
    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    .line 266
    .line 267
    .line 268
    move-result v12

    .line 269
    invoke-static {v6, v11, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 270
    .line 271
    .line 272
    move-result-object v11

    .line 273
    new-instance v12, Landroid/content/ContentValues;

    .line 274
    .line 275
    invoke-direct {v12}, Landroid/content/ContentValues;-><init>()V

    .line 276
    .line 277
    .line 278
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 279
    .line 280
    .line 281
    move-result-object v13

    .line 282
    invoke-virtual {v12, v3, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 283
    .line 284
    .line 285
    const-string v13, "sequence_num"

    .line 286
    .line 287
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 288
    .line 289
    .line 290
    move-result-object v14

    .line 291
    invoke-virtual {v12, v13, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 292
    .line 293
    .line 294
    invoke-virtual {v12, v2, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 295
    .line 296
    .line 297
    const-string v11, "event_payloads"

    .line 298
    .line 299
    invoke-virtual {v8, v11, v5, v12}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 300
    .line 301
    .line 302
    add-int/lit8 v4, v4, 0x1

    .line 303
    .line 304
    goto :goto_3

    .line 305
    :cond_5
    iget-object v0, v0, Lbb;->f:Ljava/util/Map;

    .line 306
    .line 307
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 308
    .line 309
    .line 310
    move-result-object v0

    .line 311
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 312
    .line 313
    .line 314
    move-result-object v0

    .line 315
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 316
    .line 317
    .line 318
    move-result-object v0

    .line 319
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 320
    .line 321
    .line 322
    move-result v1

    .line 323
    if-eqz v1, :cond_6

    .line 324
    .line 325
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 326
    .line 327
    .line 328
    move-result-object v1

    .line 329
    check-cast v1, Ljava/util/Map$Entry;

    .line 330
    .line 331
    new-instance v2, Landroid/content/ContentValues;

    .line 332
    .line 333
    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 334
    .line 335
    .line 336
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 337
    .line 338
    .line 339
    move-result-object v4

    .line 340
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 341
    .line 342
    .line 343
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 344
    .line 345
    .line 346
    move-result-object v4

    .line 347
    check-cast v4, Ljava/lang/String;

    .line 348
    .line 349
    const-string v6, "name"

    .line 350
    .line 351
    invoke-virtual {v2, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    .line 353
    .line 354
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 355
    .line 356
    .line 357
    move-result-object v1

    .line 358
    check-cast v1, Ljava/lang/String;

    .line 359
    .line 360
    const-string v4, "value"

    .line 361
    .line 362
    invoke-virtual {v2, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    .line 364
    .line 365
    const-string v1, "event_metadata"

    .line 366
    .line 367
    invoke-virtual {v8, v1, v5, v2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 368
    .line 369
    .line 370
    goto :goto_4

    .line 371
    :cond_6
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 372
    .line 373
    .line 374
    move-result-object v0

    .line 375
    :goto_5
    return-object v0

    .line 376
    :pswitch_0
    iget-object v1, v0, Lv6;->j:Ljava/lang/Object;

    .line 377
    .line 378
    check-cast v1, Lfq0;

    .line 379
    .line 380
    iget-object v6, v0, Lv6;->k:Ljava/lang/Object;

    .line 381
    .line 382
    check-cast v6, Ljava/util/ArrayList;

    .line 383
    .line 384
    iget-object v0, v0, Lv6;->l:Ljava/lang/Object;

    .line 385
    .line 386
    check-cast v0, Lkb;

    .line 387
    .line 388
    move-object/from16 v7, p1

    .line 389
    .line 390
    check-cast v7, Landroid/database/Cursor;

    .line 391
    .line 392
    sget-object v8, Lfq0;->m:Lws;

    .line 393
    .line 394
    :goto_6
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    .line 395
    .line 396
    .line 397
    move-result v8

    .line 398
    if-eqz v8, :cond_f

    .line 399
    .line 400
    invoke-interface {v7, v3}, Landroid/database/Cursor;->getLong(I)J

    .line 401
    .line 402
    .line 403
    move-result-wide v8

    .line 404
    const/4 v10, 0x7

    .line 405
    invoke-interface {v7, v10}, Landroid/database/Cursor;->getInt(I)I

    .line 406
    .line 407
    .line 408
    move-result v10

    .line 409
    if-eqz v10, :cond_7

    .line 410
    .line 411
    move v10, v4

    .line 412
    goto :goto_7

    .line 413
    :cond_7
    move v10, v3

    .line 414
    :goto_7
    new-instance v11, Lh5;

    .line 415
    .line 416
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 417
    .line 418
    .line 419
    new-instance v12, Ljava/util/HashMap;

    .line 420
    .line 421
    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 422
    .line 423
    .line 424
    iput-object v12, v11, Lh5;->n:Ljava/lang/Object;

    .line 425
    .line 426
    invoke-interface {v7, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 427
    .line 428
    .line 429
    move-result-object v12

    .line 430
    if-eqz v12, :cond_e

    .line 431
    .line 432
    iput-object v12, v11, Lh5;->c:Ljava/lang/Object;

    .line 433
    .line 434
    const/4 v12, 0x2

    .line 435
    invoke-interface {v7, v12}, Landroid/database/Cursor;->getLong(I)J

    .line 436
    .line 437
    .line 438
    move-result-wide v12

    .line 439
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 440
    .line 441
    .line 442
    move-result-object v12

    .line 443
    iput-object v12, v11, Lh5;->l:Ljava/lang/Object;

    .line 444
    .line 445
    const/4 v12, 0x3

    .line 446
    invoke-interface {v7, v12}, Landroid/database/Cursor;->getLong(I)J

    .line 447
    .line 448
    .line 449
    move-result-wide v12

    .line 450
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 451
    .line 452
    .line 453
    move-result-object v12

    .line 454
    iput-object v12, v11, Lh5;->m:Ljava/lang/Object;

    .line 455
    .line 456
    const/4 v12, 0x4

    .line 457
    if-eqz v10, :cond_9

    .line 458
    .line 459
    new-instance v10, Lts;

    .line 460
    .line 461
    invoke-interface {v7, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object v12

    .line 465
    if-nez v12, :cond_8

    .line 466
    .line 467
    sget-object v12, Lfq0;->m:Lws;

    .line 468
    .line 469
    goto :goto_8

    .line 470
    :cond_8
    new-instance v13, Lws;

    .line 471
    .line 472
    invoke-direct {v13, v12}, Lws;-><init>(Ljava/lang/String;)V

    .line 473
    .line 474
    .line 475
    move-object v12, v13

    .line 476
    :goto_8
    const/4 v13, 0x5

    .line 477
    invoke-interface {v7, v13}, Landroid/database/Cursor;->getBlob(I)[B

    .line 478
    .line 479
    .line 480
    move-result-object v13

    .line 481
    invoke-direct {v10, v12, v13}, Lts;-><init>(Lws;[B)V

    .line 482
    .line 483
    .line 484
    iput-object v10, v11, Lh5;->k:Ljava/lang/Object;

    .line 485
    .line 486
    move-object/from16 v19, v1

    .line 487
    .line 488
    move-object/from16 v20, v2

    .line 489
    .line 490
    move v2, v3

    .line 491
    move-object/from16 v17, v5

    .line 492
    .line 493
    goto/16 :goto_c

    .line 494
    .line 495
    :cond_9
    new-instance v10, Lts;

    .line 496
    .line 497
    invoke-interface {v7, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 498
    .line 499
    .line 500
    move-result-object v12

    .line 501
    if-nez v12, :cond_a

    .line 502
    .line 503
    sget-object v12, Lfq0;->m:Lws;

    .line 504
    .line 505
    goto :goto_9

    .line 506
    :cond_a
    new-instance v13, Lws;

    .line 507
    .line 508
    invoke-direct {v13, v12}, Lws;-><init>(Ljava/lang/String;)V

    .line 509
    .line 510
    .line 511
    move-object v12, v13

    .line 512
    :goto_9
    invoke-virtual {v1}, Lfq0;->b()Landroid/database/sqlite/SQLiteDatabase;

    .line 513
    .line 514
    .line 515
    move-result-object v13

    .line 516
    filled-new-array {v2}, [Ljava/lang/String;

    .line 517
    .line 518
    .line 519
    move-result-object v15

    .line 520
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 521
    .line 522
    .line 523
    move-result-object v14

    .line 524
    filled-new-array {v14}, [Ljava/lang/String;

    .line 525
    .line 526
    .line 527
    move-result-object v17

    .line 528
    const/16 v19, 0x0

    .line 529
    .line 530
    const-string v20, "sequence_num"

    .line 531
    .line 532
    const-string v14, "event_payloads"

    .line 533
    .line 534
    const-string v16, "event_id = ?"

    .line 535
    .line 536
    const/16 v18, 0x0

    .line 537
    .line 538
    invoke-virtual/range {v13 .. v20}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 539
    .line 540
    .line 541
    move-result-object v13

    .line 542
    :try_start_0
    sget-object v14, Lfq0;->m:Lws;

    .line 543
    .line 544
    new-instance v14, Ljava/util/ArrayList;

    .line 545
    .line 546
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 547
    .line 548
    .line 549
    move v15, v3

    .line 550
    :goto_a
    invoke-interface {v13}, Landroid/database/Cursor;->moveToNext()Z

    .line 551
    .line 552
    .line 553
    move-result v16

    .line 554
    if-eqz v16, :cond_b

    .line 555
    .line 556
    invoke-interface {v13, v3}, Landroid/database/Cursor;->getBlob(I)[B

    .line 557
    .line 558
    .line 559
    move-result-object v4

    .line 560
    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 561
    .line 562
    .line 563
    array-length v4, v4

    .line 564
    add-int/2addr v15, v4

    .line 565
    const/4 v4, 0x1

    .line 566
    goto :goto_a

    .line 567
    :cond_b
    new-array v4, v15, [B

    .line 568
    .line 569
    move v15, v3

    .line 570
    move-object/from16 v17, v5

    .line 571
    .line 572
    move v5, v15

    .line 573
    :goto_b
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 574
    .line 575
    .line 576
    move-result v3

    .line 577
    if-ge v15, v3, :cond_c

    .line 578
    .line 579
    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 580
    .line 581
    .line 582
    move-result-object v3

    .line 583
    check-cast v3, [B

    .line 584
    .line 585
    move-object/from16 v19, v1

    .line 586
    .line 587
    array-length v1, v3

    .line 588
    move-object/from16 v20, v2

    .line 589
    .line 590
    const/4 v2, 0x0

    .line 591
    invoke-static {v3, v2, v4, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 592
    .line 593
    .line 594
    array-length v1, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 595
    add-int/2addr v5, v1

    .line 596
    add-int/lit8 v15, v15, 0x1

    .line 597
    .line 598
    move-object/from16 v1, v19

    .line 599
    .line 600
    move-object/from16 v2, v20

    .line 601
    .line 602
    goto :goto_b

    .line 603
    :cond_c
    move-object/from16 v19, v1

    .line 604
    .line 605
    move-object/from16 v20, v2

    .line 606
    .line 607
    const/4 v2, 0x0

    .line 608
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    .line 609
    .line 610
    .line 611
    invoke-direct {v10, v12, v4}, Lts;-><init>(Lws;[B)V

    .line 612
    .line 613
    .line 614
    iput-object v10, v11, Lh5;->k:Ljava/lang/Object;

    .line 615
    .line 616
    :goto_c
    const/4 v1, 0x6

    .line 617
    invoke-interface {v7, v1}, Landroid/database/Cursor;->isNull(I)Z

    .line 618
    .line 619
    .line 620
    move-result v3

    .line 621
    if-nez v3, :cond_d

    .line 622
    .line 623
    invoke-interface {v7, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 624
    .line 625
    .line 626
    move-result v1

    .line 627
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 628
    .line 629
    .line 630
    move-result-object v1

    .line 631
    iput-object v1, v11, Lh5;->j:Ljava/lang/Object;

    .line 632
    .line 633
    :cond_d
    invoke-virtual {v11}, Lh5;->d()Lbb;

    .line 634
    .line 635
    .line 636
    move-result-object v1

    .line 637
    new-instance v3, Lhb;

    .line 638
    .line 639
    invoke-direct {v3, v8, v9, v0, v1}, Lhb;-><init>(JLkb;Lbb;)V

    .line 640
    .line 641
    .line 642
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 643
    .line 644
    .line 645
    move v3, v2

    .line 646
    move-object/from16 v5, v17

    .line 647
    .line 648
    move-object/from16 v1, v19

    .line 649
    .line 650
    move-object/from16 v2, v20

    .line 651
    .line 652
    const/4 v4, 0x1

    .line 653
    goto/16 :goto_6

    .line 654
    .line 655
    :catchall_0
    move-exception v0

    .line 656
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    .line 657
    .line 658
    .line 659
    throw v0

    .line 660
    :cond_e
    move-object/from16 v17, v5

    .line 661
    .line 662
    const-string v0, "Null transportName"

    .line 663
    .line 664
    invoke-static {v0}, Ls31;->f(Ljava/lang/String;)V

    .line 665
    .line 666
    .line 667
    goto :goto_d

    .line 668
    :cond_f
    move-object/from16 v17, v5

    .line 669
    .line 670
    :goto_d
    return-object v17

    .line 671
    :pswitch_data_0
    .packed-switch 0x12
        :pswitch_0
    .end packed-switch
.end method

.method public b(Lij0;)V
    .locals 13

    .line 1
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lby0;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    sget-object v0, Lb11;->a:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 11
    .line 12
    move-object v1, v0

    .line 13
    check-cast v1, Lby0;

    .line 14
    .line 15
    monitor-enter v1

    .line 16
    :try_start_0
    iget-wide v2, v1, Lby0;->c:J

    .line 17
    .line 18
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    cmp-long v0, v2, v4

    .line 24
    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    iget-wide v6, v1, Lby0;->b:J

    .line 28
    .line 29
    add-long/2addr v2, v6

    .line 30
    :goto_0
    move-wide v7, v2

    .line 31
    goto :goto_1

    .line 32
    :catchall_0
    move-exception v0

    .line 33
    move-object p0, v0

    .line 34
    goto :goto_3

    .line 35
    :cond_0
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    :try_start_1
    iget-wide v2, v1, Lby0;->a:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 37
    .line 38
    const-wide v6, 0x7fffffffffffffffL

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    cmp-long v0, v2, v6

    .line 44
    .line 45
    if-eqz v0, :cond_1

    .line 46
    .line 47
    const-wide v6, 0x7ffffffffffffffeL

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    cmp-long v0, v2, v6

    .line 53
    .line 54
    if-nez v0, :cond_2

    .line 55
    .line 56
    :cond_1
    move-wide v2, v4

    .line 57
    :cond_2
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 58
    goto :goto_0

    .line 59
    :goto_1
    monitor-exit v1

    .line 60
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 61
    .line 62
    move-object v2, v0

    .line 63
    check-cast v2, Lby0;

    .line 64
    .line 65
    monitor-enter v2

    .line 66
    :try_start_3
    iget-wide v0, v2, Lby0;->b:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 67
    .line 68
    monitor-exit v2

    .line 69
    cmp-long v2, v7, v4

    .line 70
    .line 71
    if-eqz v2, :cond_5

    .line 72
    .line 73
    cmp-long v2, v0, v4

    .line 74
    .line 75
    if-nez v2, :cond_3

    .line 76
    .line 77
    goto :goto_2

    .line 78
    :cond_3
    iget-object v2, p0, Lv6;->j:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v2, Llw;

    .line 81
    .line 82
    iget-wide v3, v2, Llw;->t:J

    .line 83
    .line 84
    cmp-long v3, v0, v3

    .line 85
    .line 86
    if-eqz v3, :cond_4

    .line 87
    .line 88
    invoke-virtual {v2}, Llw;->a()Lkw;

    .line 89
    .line 90
    .line 91
    move-result-object v2

    .line 92
    iput-wide v0, v2, Lkw;->s:J

    .line 93
    .line 94
    new-instance v0, Llw;

    .line 95
    .line 96
    invoke-direct {v0, v2}, Llw;-><init>(Lkw;)V

    .line 97
    .line 98
    .line 99
    iput-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 100
    .line 101
    iget-object v1, p0, Lv6;->l:Ljava/lang/Object;

    .line 102
    .line 103
    check-cast v1, Lbz0;

    .line 104
    .line 105
    invoke-interface {v1, v0}, Lbz0;->d(Llw;)V

    .line 106
    .line 107
    .line 108
    :cond_4
    invoke-virtual {p1}, Lij0;->a()I

    .line 109
    .line 110
    .line 111
    move-result v10

    .line 112
    iget-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast v0, Lbz0;

    .line 115
    .line 116
    const/4 v1, 0x0

    .line 117
    invoke-interface {v0, p1, v10, v1}, Lbz0;->b(Lij0;II)V

    .line 118
    .line 119
    .line 120
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 121
    .line 122
    move-object v6, p0

    .line 123
    check-cast v6, Lbz0;

    .line 124
    .line 125
    const/4 v11, 0x0

    .line 126
    const/4 v12, 0x0

    .line 127
    const/4 v9, 0x1

    .line 128
    invoke-interface/range {v6 .. v12}, Lbz0;->a(JIIILaz0;)V

    .line 129
    .line 130
    .line 131
    :cond_5
    :goto_2
    return-void

    .line 132
    :catchall_1
    move-exception v0

    .line 133
    move-object p0, v0

    .line 134
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 135
    throw p0

    .line 136
    :catchall_2
    move-exception v0

    .line 137
    move-object p0, v0

    .line 138
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 139
    :try_start_6
    throw p0

    .line 140
    :goto_3
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 141
    throw p0
.end method

.method public c(Lby0;Ldv;Ltz0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lv6;->k:Ljava/lang/Object;

    .line 2
    .line 3
    invoke-virtual {p3}, Ltz0;->a()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p3}, Ltz0;->b()V

    .line 7
    .line 8
    .line 9
    iget p1, p3, Ltz0;->d:I

    .line 10
    .line 11
    const/4 p3, 0x5

    .line 12
    invoke-interface {p2, p1, p3}, Ldv;->n(II)Lbz0;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    iput-object p1, p0, Lv6;->l:Ljava/lang/Object;

    .line 17
    .line 18
    iget-object p0, p0, Lv6;->j:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Llw;

    .line 21
    .line 22
    invoke-interface {p1, p0}, Lbz0;->d(Llw;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public bridge synthetic d(Ljava/lang/Class;Lxh0;)Lvs;
    .locals 1

    .line 1
    iget v0, p0, Lv6;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    iget-object p2, p0, Lv6;->k:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p2, Ljava/util/HashMap;

    .line 16
    .line 17
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_0
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v0, Ljava/util/HashMap;

    .line 24
    .line 25
    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    iget-object p2, p0, Lv6;->k:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p2, Ljava/util/HashMap;

    .line 31
    .line 32
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    return-object p0

    .line 36
    nop

    .line 37
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public e(I)J
    .locals 3

    .line 1
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, [J

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    const/4 v1, 0x1

    .line 7
    if-ltz p1, :cond_0

    .line 8
    .line 9
    move v2, v1

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    move v2, v0

    .line 12
    :goto_0
    invoke-static {v2}, Lza2;->f(Z)V

    .line 13
    .line 14
    .line 15
    array-length v2, p0

    .line 16
    if-ge p1, v2, :cond_1

    .line 17
    .line 18
    move v0, v1

    .line 19
    :cond_1
    invoke-static {v0}, Lza2;->f(Z)V

    .line 20
    .line 21
    .line 22
    aget-wide v0, p0, p1

    .line 23
    .line 24
    return-wide v0
.end method

.method public f()Lxl;
    .locals 3

    .line 1
    new-instance v0, Lo20;

    .line 2
    .line 3
    iget-object v1, p0, Lv6;->j:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    .line 6
    .line 7
    iget-object v2, p0, Lv6;->l:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Ljava/lang/String;

    .line 10
    .line 11
    iget-object p0, p0, Lv6;->k:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lm5;

    .line 14
    .line 15
    invoke-direct {v0, v1, v2, p0}, Lo20;-><init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;Ljava/lang/String;Lm5;)V

    .line 16
    .line 17
    .line 18
    return-object v0
.end method

.method public g()V
    .locals 7

    .line 1
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Luh;

    .line 4
    .line 5
    :goto_0
    iget-object v1, v0, Luh;->c:Lpj0;

    .line 6
    .line 7
    invoke-virtual {v1}, Lpj0;->f()Let;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    const/4 v2, 0x2

    .line 14
    invoke-virtual {v1}, Let;->b()I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    if-ne v3, v2, :cond_1

    .line 19
    .line 20
    check-cast v1, Lth;

    .line 21
    .line 22
    iget-object v2, p0, Lv6;->l:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v2, [I

    .line 25
    .line 26
    array-length v3, v2

    .line 27
    const/4 v4, 0x0

    .line 28
    :goto_1
    if-ge v4, v3, :cond_1

    .line 29
    .line 30
    aget v5, v2, v4

    .line 31
    .line 32
    iget v6, v1, Lth;->c:I

    .line 33
    .line 34
    if-ne v6, v5, :cond_0

    .line 35
    .line 36
    iget-object v1, p0, Lv6;->j:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v1, Ljava/util/ArrayList;

    .line 39
    .line 40
    new-instance v2, Lwh;

    .line 41
    .line 42
    iget-object v3, v0, Luh;->c:Lpj0;

    .line 43
    .line 44
    invoke-virtual {v3}, Lpj0;->d()Let;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    check-cast v3, Lth;

    .line 49
    .line 50
    invoke-direct {v2, v3}, Lwh;-><init>(Lth;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_1
    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 7

    .line 1
    iget v0, p0, Lv6;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance v2, Loy2;

    .line 7
    .line 8
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    new-instance v3, Llg0;

    .line 12
    .line 13
    const/16 v0, 0xd

    .line 14
    .line 15
    invoke-direct {v3, v0}, Llg0;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v0, Lbo;

    .line 21
    .line 22
    invoke-virtual {v0}, Lbo;->get()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    move-object v4, v0

    .line 27
    check-cast v4, Lao;

    .line 28
    .line 29
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v0, Lh5;

    .line 32
    .line 33
    invoke-virtual {v0}, Lh5;->get()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    move-object v5, v0

    .line 38
    check-cast v5, Lgr;

    .line 39
    .line 40
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast p0, Lk9;

    .line 43
    .line 44
    invoke-virtual {p0}, Lk9;->get()Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    move-object v6, p0

    .line 49
    check-cast v6, Lk9;

    .line 50
    .line 51
    new-instance v1, Loz0;

    .line 52
    .line 53
    invoke-direct/range {v1 .. v6}, Loz0;-><init>(Lah;Lah;Lao;Lgr;Lk9;)V

    .line 54
    .line 55
    .line 56
    return-object v1

    .line 57
    :pswitch_0
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v0, Lbm0;

    .line 60
    .line 61
    invoke-interface {v0}, Lbm0;->get()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    move-object v2, v0

    .line 66
    check-cast v2, Landroid/content/Context;

    .line 67
    .line 68
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast v0, Lbm0;

    .line 71
    .line 72
    invoke-interface {v0}, Lbm0;->get()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    move-object v3, v0

    .line 77
    check-cast v3, Lfq0;

    .line 78
    .line 79
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 80
    .line 81
    check-cast p0, Loy2;

    .line 82
    .line 83
    invoke-virtual {p0}, Loy2;->get()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    move-object v4, p0

    .line 88
    check-cast v4, Lib;

    .line 89
    .line 90
    new-instance v1, Lv6;

    .line 91
    .line 92
    const/16 v5, 0xf

    .line 93
    .line 94
    const/4 v6, 0x0

    .line 95
    invoke-direct/range {v1 .. v6}, Lv6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 96
    .line 97
    .line 98
    return-object v1

    .line 99
    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_0
    .end packed-switch
.end method

.method public h(J)Ljava/util/List;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lv6;->j:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Ljava/util/List;

    .line 6
    .line 7
    new-instance v2, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 10
    .line 11
    .line 12
    new-instance v3, Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 15
    .line 16
    .line 17
    const/4 v4, 0x0

    .line 18
    move v5, v4

    .line 19
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 20
    .line 21
    .line 22
    move-result v6

    .line 23
    if-ge v5, v6, :cond_2

    .line 24
    .line 25
    iget-object v6, v0, Lv6;->k:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v6, [J

    .line 28
    .line 29
    mul-int/lit8 v7, v5, 0x2

    .line 30
    .line 31
    aget-wide v8, v6, v7

    .line 32
    .line 33
    cmp-long v8, v8, p1

    .line 34
    .line 35
    if-gtz v8, :cond_1

    .line 36
    .line 37
    add-int/lit8 v7, v7, 0x1

    .line 38
    .line 39
    aget-wide v7, v6, v7

    .line 40
    .line 41
    cmp-long v6, p1, v7

    .line 42
    .line 43
    if-gez v6, :cond_1

    .line 44
    .line 45
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v6

    .line 49
    check-cast v6, Li41;

    .line 50
    .line 51
    iget-object v7, v6, Li41;->a:Lgk;

    .line 52
    .line 53
    iget v8, v7, Lgk;->e:F

    .line 54
    .line 55
    const v9, -0x800001

    .line 56
    .line 57
    .line 58
    cmpl-float v8, v8, v9

    .line 59
    .line 60
    if-nez v8, :cond_0

    .line 61
    .line 62
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    goto :goto_1

    .line 66
    :cond_0
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    :cond_1
    :goto_1
    add-int/lit8 v5, v5, 0x1

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_2
    new-instance v0, Lh8;

    .line 73
    .line 74
    const/16 v1, 0x10

    .line 75
    .line 76
    invoke-direct {v0, v1}, Lh8;-><init>(I)V

    .line 77
    .line 78
    .line 79
    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 80
    .line 81
    .line 82
    :goto_2
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    if-ge v4, v0, :cond_3

    .line 87
    .line 88
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    check-cast v0, Li41;

    .line 93
    .line 94
    iget-object v0, v0, Li41;->a:Lgk;

    .line 95
    .line 96
    iget-object v6, v0, Lgk;->a:Ljava/lang/CharSequence;

    .line 97
    .line 98
    iget-object v9, v0, Lgk;->d:Landroid/graphics/Bitmap;

    .line 99
    .line 100
    iget-object v7, v0, Lgk;->b:Landroid/text/Layout$Alignment;

    .line 101
    .line 102
    iget-object v8, v0, Lgk;->c:Landroid/text/Layout$Alignment;

    .line 103
    .line 104
    iget v12, v0, Lgk;->g:I

    .line 105
    .line 106
    iget v13, v0, Lgk;->h:F

    .line 107
    .line 108
    iget v14, v0, Lgk;->i:I

    .line 109
    .line 110
    iget v15, v0, Lgk;->n:I

    .line 111
    .line 112
    iget v1, v0, Lgk;->o:F

    .line 113
    .line 114
    iget v5, v0, Lgk;->j:F

    .line 115
    .line 116
    iget v10, v0, Lgk;->k:F

    .line 117
    .line 118
    iget-boolean v11, v0, Lgk;->l:Z

    .line 119
    .line 120
    move/from16 v16, v1

    .line 121
    .line 122
    iget v1, v0, Lgk;->m:I

    .line 123
    .line 124
    move/from16 v20, v1

    .line 125
    .line 126
    iget v1, v0, Lgk;->p:I

    .line 127
    .line 128
    move/from16 v21, v1

    .line 129
    .line 130
    iget v1, v0, Lgk;->q:F

    .line 131
    .line 132
    iget v0, v0, Lgk;->r:I

    .line 133
    .line 134
    move/from16 v23, v0

    .line 135
    .line 136
    rsub-int/lit8 v0, v4, -0x1

    .line 137
    .line 138
    int-to-float v0, v0

    .line 139
    move/from16 v17, v5

    .line 140
    .line 141
    new-instance v5, Lgk;

    .line 142
    .line 143
    move/from16 v19, v11

    .line 144
    .line 145
    const/4 v11, 0x1

    .line 146
    move/from16 v22, v1

    .line 147
    .line 148
    move/from16 v18, v10

    .line 149
    .line 150
    move v10, v0

    .line 151
    invoke-direct/range {v5 .. v23}, Lgk;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;Landroid/text/Layout$Alignment;Landroid/graphics/Bitmap;FIIFIIFFFZIIFI)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 155
    .line 156
    .line 157
    add-int/lit8 v4, v4, 0x1

    .line 158
    .line 159
    goto :goto_2

    .line 160
    :cond_3
    return-object v2
.end method

.method public i()Ljava/lang/Object;
    .locals 9

    .line 1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lao;

    .line 4
    .line 5
    iget-object v1, p0, Lv6;->k:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lkb;

    .line 8
    .line 9
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lbb;

    .line 12
    .line 13
    iget-object v2, v0, Lao;->d:Lfq0;

    .line 14
    .line 15
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    iget-object v3, v1, Lkb;->c:Lfl0;

    .line 19
    .line 20
    iget-object v4, p0, Lbb;->a:Ljava/lang/String;

    .line 21
    .line 22
    iget-object v5, v1, Lkb;->a:Ljava/lang/String;

    .line 23
    .line 24
    const-string v6, "TransportRuntime."

    .line 25
    .line 26
    const-string v7, "SQLiteEventStore"

    .line 27
    .line 28
    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v6

    .line 32
    new-instance v7, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    const-string v8, "Storing event with priority="

    .line 35
    .line 36
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    const-string v3, ", name="

    .line 43
    .line 44
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    const-string v3, " for destination "

    .line 51
    .line 52
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v3

    .line 62
    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    new-instance v3, Lv6;

    .line 66
    .line 67
    const/16 v4, 0x13

    .line 68
    .line 69
    invoke-direct {v3, v2, v1, p0, v4}, Lv6;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2, v3}, Lfq0;->d(Ldq0;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    check-cast p0, Ljava/lang/Long;

    .line 77
    .line 78
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 79
    .line 80
    .line 81
    iget-object p0, v0, Lao;->a:Lv6;

    .line 82
    .line 83
    const/4 v0, 0x1

    .line 84
    const/4 v2, 0x0

    .line 85
    invoke-virtual {p0, v1, v0, v2}, Lv6;->G(Lkb;IZ)V

    .line 86
    .line 87
    .line 88
    const/4 p0, 0x0

    .line 89
    return-object p0
.end method

.method public j()Ljava/util/List;
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4
    .line 5
    new-instance v1, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v1, p0, Lv6;->j:Ljava/lang/Object;

    .line 11
    .line 12
    return-object v0

    .line 13
    :catchall_0
    move-exception v0

    .line 14
    new-instance v1, Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object v1, p0, Lv6;->j:Ljava/lang/Object;

    .line 20
    .line 21
    throw v0
.end method

.method public k(Landroid/os/Bundle;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/HashSet;

    .line 4
    .line 5
    iget-object v1, p0, Lv6;->l:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Landroid/content/Context;

    .line 8
    .line 9
    sget v2, Lcn0;->androidx_startup:I

    .line 10
    .line 11
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    if-eqz p1, :cond_2

    .line 16
    .line 17
    :try_start_0
    new-instance v2, Ljava/util/HashSet;

    .line 18
    .line 19
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v4

    .line 34
    if-eqz v4, :cond_1

    .line 35
    .line 36
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    check-cast v4, Ljava/lang/String;

    .line 41
    .line 42
    const/4 v5, 0x0

    .line 43
    invoke-virtual {p1, v4, v5}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v5

    .line 47
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v5

    .line 51
    if-eqz v5, :cond_0

    .line 52
    .line 53
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    const-class v5, Li50;

    .line 58
    .line 59
    invoke-virtual {v5, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 60
    .line 61
    .line 62
    move-result v5

    .line 63
    if-eqz v5, :cond_0

    .line 64
    .line 65
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_1
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-eqz v0, :cond_2

    .line 78
    .line 79
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    check-cast v0, Ljava/lang/Class;

    .line 84
    .line 85
    invoke-virtual {p0, v0, v2}, Lv6;->m(Ljava/lang/Class;Ljava/util/HashSet;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    .line 87
    .line 88
    goto :goto_1

    .line 89
    :catch_0
    move-exception p0

    .line 90
    new-instance p1, Lep;

    .line 91
    .line 92
    invoke-direct {p1, p0}, Lep;-><init>(Ljava/lang/Throwable;)V

    .line 93
    .line 94
    .line 95
    throw p1

    .line 96
    :cond_2
    return-void
.end method

.method public l()Ljavax/crypto/Cipher;
    .locals 8

    .line 1
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/security/Key;

    .line 4
    .line 5
    iget-object v1, p0, Lv6;->l:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lat;

    .line 8
    .line 9
    iget-object p0, p0, Lv6;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Ls3;

    .line 12
    .line 13
    iget-object v2, p0, Ls3;->c:Lr;

    .line 14
    .line 15
    invoke-virtual {v1, v2}, Lat;->a(Lr;)Ljavax/crypto/Cipher;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    iget-object v2, p0, Ls3;->j:Lh;

    .line 20
    .line 21
    iget-object p0, p0, Ls3;->c:Lr;

    .line 22
    .line 23
    iget-object v3, p0, Lr;->c:Ljava/lang/String;

    .line 24
    .line 25
    const-string v4, "1.3.6.1.4.1.188.7.1.1.2"

    .line 26
    .line 27
    const/4 v5, 0x2

    .line 28
    if-eqz v2, :cond_3

    .line 29
    .line 30
    instance-of v6, v2, Lal;

    .line 31
    .line 32
    if-nez v6, :cond_3

    .line 33
    .line 34
    :try_start_0
    sget-object v6, Lat;->a:Ljava/util/HashMap;

    .line 35
    .line 36
    invoke-virtual {v6, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    check-cast v6, Ljava/lang/String;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_2

    .line 41
    .line 42
    if-eqz v6, :cond_0

    .line 43
    .line 44
    :try_start_1
    invoke-static {v6}, Ljava/security/AlgorithmParameters;->getInstance(Ljava/lang/String;)Ljava/security/AlgorithmParameters;

    .line 45
    .line 46
    .line 47
    move-result-object p0
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_0

    .line 48
    goto :goto_0

    .line 49
    :catch_0
    :cond_0
    :try_start_2
    iget-object p0, p0, Lr;->c:Ljava/lang/String;

    .line 50
    .line 51
    invoke-static {p0}, Ljava/security/AlgorithmParameters;->getInstance(Ljava/lang/String;)Ljava/security/AlgorithmParameters;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    :goto_0
    sget-object v6, Lke;->a:Ljava/util/HashSet;
    :try_end_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_2

    .line 56
    .line 57
    :try_start_3
    invoke-interface {v2}, Lh;->b()Lv;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    invoke-virtual {v6}, Lo;->g()[B

    .line 62
    .line 63
    .line 64
    move-result-object v6

    .line 65
    const-string v7, "ASN.1"

    .line 66
    .line 67
    invoke-virtual {p0, v6, v7}, Ljava/security/AlgorithmParameters;->init([BLjava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 68
    .line 69
    .line 70
    goto :goto_1

    .line 71
    :catch_1
    :try_start_4
    invoke-interface {v2}, Lh;->b()Lv;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    invoke-virtual {v6}, Lo;->g()[B

    .line 76
    .line 77
    .line 78
    move-result-object v6

    .line 79
    invoke-virtual {p0, v6}, Ljava/security/AlgorithmParameters;->init([B)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4 .. :try_end_4} :catch_2

    .line 80
    .line 81
    .line 82
    :goto_1
    :try_start_5
    invoke-virtual {v1, v5, v0, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/AlgorithmParameters;)V

    .line 83
    .line 84
    .line 85
    goto :goto_4

    .line 86
    :catch_2
    move-exception p0

    .line 87
    goto :goto_2

    .line 88
    :catch_3
    move-exception p0

    .line 89
    new-instance v6, Lge;

    .line 90
    .line 91
    const-string v7, "error encoding algorithm parameters."

    .line 92
    .line 93
    invoke-direct {v6, v7, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 94
    .line 95
    .line 96
    throw v6
    :try_end_5
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_5} :catch_2

    .line 97
    :goto_2
    sget-object v6, Lee;->a:Lr;

    .line 98
    .line 99
    iget-object v6, v6, Lr;->c:Ljava/lang/String;

    .line 100
    .line 101
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v6

    .line 105
    if-nez v6, :cond_2

    .line 106
    .line 107
    sget-object v6, Lfe;->a:Ljava/lang/String;

    .line 108
    .line 109
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result v6

    .line 113
    if-nez v6, :cond_2

    .line 114
    .line 115
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result v4

    .line 119
    if-nez v4, :cond_2

    .line 120
    .line 121
    sget-object v4, Lfe;->b:Ljava/lang/String;

    .line 122
    .line 123
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v4

    .line 127
    if-nez v4, :cond_2

    .line 128
    .line 129
    sget-object v4, Lfe;->c:Ljava/lang/String;

    .line 130
    .line 131
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v4

    .line 135
    if-nez v4, :cond_2

    .line 136
    .line 137
    sget-object v4, Lfe;->d:Ljava/lang/String;

    .line 138
    .line 139
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v3

    .line 143
    if-eqz v3, :cond_1

    .line 144
    .line 145
    goto :goto_3

    .line 146
    :cond_1
    throw p0

    .line 147
    :cond_2
    :goto_3
    new-instance p0, Ljavax/crypto/spec/IvParameterSpec;

    .line 148
    .line 149
    invoke-static {v2}, Ls;->r(Ljava/lang/Object;)Ls;

    .line 150
    .line 151
    .line 152
    move-result-object v2

    .line 153
    iget-object v2, v2, Ls;->c:[B

    .line 154
    .line 155
    invoke-direct {p0, v2}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v1, v5, v0, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 159
    .line 160
    .line 161
    :goto_4
    return-object v1

    .line 162
    :cond_3
    sget-object p0, Lee;->a:Lr;

    .line 163
    .line 164
    iget-object p0, p0, Lr;->c:Ljava/lang/String;

    .line 165
    .line 166
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    move-result p0

    .line 170
    if-nez p0, :cond_5

    .line 171
    .line 172
    sget-object p0, Lfe;->a:Ljava/lang/String;

    .line 173
    .line 174
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result p0

    .line 178
    if-nez p0, :cond_5

    .line 179
    .line 180
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 181
    .line 182
    .line 183
    move-result p0

    .line 184
    if-nez p0, :cond_5

    .line 185
    .line 186
    const-string p0, "1.2.840.113533.7.66.10"

    .line 187
    .line 188
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 189
    .line 190
    .line 191
    move-result p0

    .line 192
    if-eqz p0, :cond_4

    .line 193
    .line 194
    goto :goto_5

    .line 195
    :cond_4
    invoke-virtual {v1, v5, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 196
    .line 197
    .line 198
    return-object v1

    .line 199
    :cond_5
    :goto_5
    new-instance p0, Ljavax/crypto/spec/IvParameterSpec;

    .line 200
    .line 201
    const/16 v2, 0x8

    .line 202
    .line 203
    new-array v2, v2, [B

    .line 204
    .line 205
    invoke-direct {p0, v2}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 206
    .line 207
    .line 208
    invoke-virtual {v1, v5, v0, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 209
    .line 210
    .line 211
    return-object v1
.end method

.method public m(Ljava/lang/Class;Ljava/util/HashSet;)Ljava/lang/Object;
    .locals 5

    .line 1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/HashMap;

    .line 4
    .line 5
    const-string v1, "Cannot initialize "

    .line 6
    .line 7
    invoke-static {}, Landroidx/tracing/Trace;->isEnabled()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-static {v2}, Landroidx/tracing/Trace;->beginSection(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    invoke-virtual {p2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-nez v2, :cond_4

    .line 25
    .line 26
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-nez v1, :cond_3

    .line 31
    .line 32
    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 33
    .line 34
    .line 35
    const/4 v1, 0x0

    .line 36
    :try_start_1
    invoke-virtual {p1, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    check-cast v1, Li50;

    .line 45
    .line 46
    invoke-interface {v1}, Li50;->a()Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    if-nez v3, :cond_2

    .line 55
    .line 56
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    if-eqz v3, :cond_2

    .line 65
    .line 66
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    check-cast v3, Ljava/lang/Class;

    .line 71
    .line 72
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v4

    .line 76
    if-nez v4, :cond_1

    .line 77
    .line 78
    invoke-virtual {p0, v3, p2}, Lv6;->m(Ljava/lang/Class;Ljava/util/HashSet;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    goto :goto_0

    .line 82
    :cond_2
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast p0, Landroid/content/Context;

    .line 85
    .line 86
    invoke-interface {v1, p0}, Li50;->b(Landroid/content/Context;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    invoke-virtual {p2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 94
    .line 95
    .line 96
    goto :goto_1

    .line 97
    :catchall_0
    move-exception p0

    .line 98
    :try_start_2
    new-instance p1, Lep;

    .line 99
    .line 100
    invoke-direct {p1, p0}, Lep;-><init>(Ljava/lang/Throwable;)V

    .line 101
    .line 102
    .line 103
    throw p1

    .line 104
    :cond_3
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 108
    :goto_1
    invoke-static {}, Landroidx/tracing/Trace;->endSection()V

    .line 109
    .line 110
    .line 111
    return-object p0

    .line 112
    :cond_4
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    new-instance p1, Ljava/lang/StringBuilder;

    .line 117
    .line 118
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    const-string p0, ". Cycle detected."

    .line 125
    .line 126
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 134
    .line 135
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 139
    :catchall_1
    move-exception p0

    .line 140
    invoke-static {}, Landroidx/tracing/Trace;->endSection()V

    .line 141
    .line 142
    .line 143
    throw p0
.end method

.method public n()I
    .locals 0

    .line 1
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, [J

    .line 4
    .line 5
    array-length p0, p0

    .line 6
    return p0
.end method

.method public o(I)Landroid/content/res/ColorStateList;
    .locals 2

    .line 1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/content/res/TypedArray;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Landroid/content/Context;

    .line 21
    .line 22
    invoke-static {p0, v1}, Lkw1;->a(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    if-eqz p0, :cond_0

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_0
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0
.end method

.method public p(I)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/content/res/TypedArray;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Landroid/content/Context;

    .line 21
    .line 22
    invoke-static {p0, v1}, Lkw1;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0

    .line 27
    :cond_0
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    return-object p0
.end method

.method public q(I)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/content/res/TypedArray;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Landroid/content/res/TypedArray;

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    if-eqz p1, :cond_0

    .line 21
    .line 22
    invoke-static {}, Li5;->a()Li5;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p0, Landroid/content/Context;

    .line 29
    .line 30
    monitor-enter v0

    .line 31
    :try_start_0
    iget-object v1, v0, Li5;->a:Llp0;

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    invoke-virtual {v1, p0, p1, v2}, Llp0;->e(Landroid/content/Context;IZ)Landroid/graphics/drawable/Drawable;

    .line 35
    .line 36
    .line 37
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    monitor-exit v0

    .line 39
    return-object p0

    .line 40
    :catchall_0
    move-exception p0

    .line 41
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 42
    throw p0

    .line 43
    :cond_0
    const/4 p0, 0x0

    .line 44
    return-object p0
.end method

.method public r(IILb6;)Landroid/graphics/Typeface;
    .locals 10

    .line 1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/content/res/TypedArray;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 7
    .line 8
    .line 9
    move-result v5

    .line 10
    const/4 p1, 0x0

    .line 11
    if-nez v5, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Landroid/util/TypedValue;

    .line 17
    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    new-instance v0, Landroid/util/TypedValue;

    .line 21
    .line 22
    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 26
    .line 27
    :cond_1
    iget-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 28
    .line 29
    move-object v2, v0

    .line 30
    check-cast v2, Landroid/content/Context;

    .line 31
    .line 32
    iget-object p0, p0, Lv6;->k:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast p0, Landroid/util/TypedValue;

    .line 35
    .line 36
    sget-object v0, Lop0;->a:Ljava/lang/ThreadLocal;

    .line 37
    .line 38
    invoke-virtual {v2}, Landroid/content/Context;->isRestricted()Z

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    if-eqz v0, :cond_2

    .line 43
    .line 44
    :goto_0
    return-object p1

    .line 45
    :cond_2
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    const/4 v0, 0x1

    .line 50
    invoke-virtual {v4, v5, p0, v0}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 51
    .line 52
    .line 53
    const-string v1, "ResourcesCompat"

    .line 54
    .line 55
    iget-object v0, p0, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    .line 56
    .line 57
    if-eqz v0, :cond_9

    .line 58
    .line 59
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v6

    .line 63
    const-string v0, "res/"

    .line 64
    .line 65
    invoke-virtual {v6, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    if-nez v0, :cond_3

    .line 70
    .line 71
    invoke-virtual {p3}, Lb6;->b()V

    .line 72
    .line 73
    .line 74
    goto/16 :goto_7

    .line 75
    .line 76
    :cond_3
    iget v0, p0, Landroid/util/TypedValue;->assetCookie:I

    .line 77
    .line 78
    sget-object v3, Ld01;->b:Lf90;

    .line 79
    .line 80
    invoke-static {v4, v5, v6, v0, p2}, Ld01;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-virtual {v3, v0}, Lf90;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Landroid/graphics/Typeface;

    .line 89
    .line 90
    const/16 v7, 0x18

    .line 91
    .line 92
    if-eqz v0, :cond_4

    .line 93
    .line 94
    new-instance p0, Landroid/os/Handler;

    .line 95
    .line 96
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 101
    .line 102
    .line 103
    new-instance p1, Ll7;

    .line 104
    .line 105
    invoke-direct {p1, v7, p3, v0}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 109
    .line 110
    .line 111
    move-object p1, v0

    .line 112
    goto/16 :goto_7

    .line 113
    .line 114
    :cond_4
    :try_start_0
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    const-string v8, ".xml"

    .line 119
    .line 120
    invoke-virtual {v0, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 121
    .line 122
    .line 123
    move-result v0

    .line 124
    if-eqz v0, :cond_6

    .line 125
    .line 126
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    invoke-static {v0, v4}, Lj12;->a(Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources;)Lfw;

    .line 131
    .line 132
    .line 133
    move-result-object v3
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4

    .line 134
    if-nez v3, :cond_5

    .line 135
    .line 136
    :try_start_1
    const-string p0, "Failed to find font-family tag"

    .line 137
    .line 138
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    .line 140
    .line 141
    invoke-virtual {p3}, Lb6;->b()V
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 142
    .line 143
    .line 144
    goto/16 :goto_7

    .line 145
    .line 146
    :catch_0
    move-exception v0

    .line 147
    move-object p0, v0

    .line 148
    move-object v9, p3

    .line 149
    goto :goto_4

    .line 150
    :catch_1
    move-exception v0

    .line 151
    move-object p0, v0

    .line 152
    move-object v9, p3

    .line 153
    goto :goto_5

    .line 154
    :cond_5
    :try_start_2
    iget v7, p0, Landroid/util/TypedValue;->assetCookie:I
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4

    .line 155
    .line 156
    move v8, p2

    .line 157
    move-object v9, p3

    .line 158
    :try_start_3
    invoke-static/range {v2 .. v9}, Ld01;->a(Landroid/content/Context;Lfw;Landroid/content/res/Resources;ILjava/lang/String;IILb6;)Landroid/graphics/Typeface;

    .line 159
    .line 160
    .line 161
    move-result-object p1

    .line 162
    goto :goto_7

    .line 163
    :catch_2
    move-exception v0

    .line 164
    :goto_1
    move-object p0, v0

    .line 165
    goto :goto_4

    .line 166
    :catch_3
    move-exception v0

    .line 167
    :goto_2
    move-object p0, v0

    .line 168
    goto :goto_5

    .line 169
    :catch_4
    move-exception v0

    .line 170
    move-object v9, p3

    .line 171
    goto :goto_1

    .line 172
    :catch_5
    move-exception v0

    .line 173
    move-object v9, p3

    .line 174
    goto :goto_2

    .line 175
    :cond_6
    move v8, p2

    .line 176
    move-object v9, p3

    .line 177
    iget p0, p0, Landroid/util/TypedValue;->assetCookie:I

    .line 178
    .line 179
    sget-object p2, Ld01;->a:Lmd2;

    .line 180
    .line 181
    invoke-virtual {p2, v2, v4, v5, v6}, Lmd2;->d(Landroid/content/Context;Landroid/content/res/Resources;ILjava/lang/String;)Landroid/graphics/Typeface;

    .line 182
    .line 183
    .line 184
    move-result-object p2

    .line 185
    if-eqz p2, :cond_7

    .line 186
    .line 187
    invoke-static {v4, v5, v6, p0, v8}, Ld01;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object p0

    .line 191
    invoke-virtual {v3, p0, p2}, Lf90;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    :cond_7
    if-eqz p2, :cond_8

    .line 195
    .line 196
    new-instance p0, Landroid/os/Handler;

    .line 197
    .line 198
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 199
    .line 200
    .line 201
    move-result-object p3

    .line 202
    invoke-direct {p0, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 203
    .line 204
    .line 205
    new-instance p3, Ll7;

    .line 206
    .line 207
    invoke-direct {p3, v7, v9, p2}, Ll7;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {p0, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 211
    .line 212
    .line 213
    :goto_3
    move-object p1, p2

    .line 214
    goto :goto_7

    .line 215
    :cond_8
    invoke-virtual {v9}, Lb6;->b()V
    :try_end_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 216
    .line 217
    .line 218
    goto :goto_3

    .line 219
    :goto_4
    const-string p2, "Failed to read xml resource "

    .line 220
    .line 221
    invoke-virtual {p2, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object p2

    .line 225
    invoke-static {v1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    .line 227
    .line 228
    goto :goto_6

    .line 229
    :goto_5
    const-string p2, "Failed to parse xml resource "

    .line 230
    .line 231
    invoke-virtual {p2, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 232
    .line 233
    .line 234
    move-result-object p2

    .line 235
    invoke-static {v1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 236
    .line 237
    .line 238
    :goto_6
    invoke-virtual {v9}, Lb6;->b()V

    .line 239
    .line 240
    .line 241
    :goto_7
    return-object p1

    .line 242
    :cond_9
    new-instance p1, Landroid/content/res/Resources$NotFoundException;

    .line 243
    .line 244
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object p2

    .line 248
    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object p3

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    .line 253
    .line 254
    const-string v1, "Resource \""

    .line 255
    .line 256
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 257
    .line 258
    .line 259
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    .line 261
    .line 262
    const-string p2, "\" ("

    .line 263
    .line 264
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    .line 266
    .line 267
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    const-string p2, ") is not a Font: "

    .line 271
    .line 272
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    .line 274
    .line 275
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 276
    .line 277
    .line 278
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 279
    .line 280
    .line 281
    move-result-object p0

    .line 282
    invoke-direct {p1, p0}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    .line 283
    .line 284
    .line 285
    throw p1
.end method

.method public t(Lws;Lkz0;)Lnz0;
    .locals 2

    .line 1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/Set;

    .line 4
    .line 5
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    new-instance v0, Lnz0;

    .line 12
    .line 13
    iget-object v1, p0, Lv6;->k:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Lkb;

    .line 16
    .line 17
    iget-object p0, p0, Lv6;->l:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p0, Loz0;

    .line 20
    .line 21
    invoke-direct {v0, v1, p1, p2, p0}, Lnz0;-><init>(Lkb;Lws;Lkz0;Loz0;)V

    .line 22
    .line 23
    .line 24
    return-object v0

    .line 25
    :cond_0
    const-string p0, "%s is not supported byt this factory. Supported encodings are: %s."

    .line 26
    .line 27
    filled-new-array {p1, v0}, [Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-static {p0, p1}, Ls31;->h(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    const/4 p0, 0x0

    .line 35
    return-object p0
.end method

.method public u()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lv6;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayDeque;

    .line 4
    .line 5
    iget-object v1, p0, Lv6;->l:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ljava/lang/String;

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-nez v1, :cond_1

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    check-cast v0, Ljava/lang/String;

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 29
    .line 30
    return v2

    .line 31
    :cond_1
    iget-object v0, p0, Lv6;->j:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v0, Ljava/io/BufferedReader;

    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    iput-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 40
    .line 41
    if-eqz v0, :cond_2

    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    iput-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-nez v0, :cond_1

    .line 54
    .line 55
    :goto_0
    return v2

    .line 56
    :cond_2
    const/4 p0, 0x0

    .line 57
    return p0
.end method

.method public v()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lv6;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lp80;

    .line 4
    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public w()V
    .locals 2

    .line 1
    iget-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/io/IOException;

    .line 4
    .line 5
    if-nez v0, :cond_2

    .line 6
    .line 7
    iget-object p0, p0, Lv6;->k:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lp80;

    .line 10
    .line 11
    if-eqz p0, :cond_1

    .line 12
    .line 13
    iget v0, p0, Lp80;->c:I

    .line 14
    .line 15
    iget-object v1, p0, Lp80;->m:Ljava/io/IOException;

    .line 16
    .line 17
    if-eqz v1, :cond_1

    .line 18
    .line 19
    iget p0, p0, Lp80;->n:I

    .line 20
    .line 21
    if-gt p0, v0, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    throw v1

    .line 25
    :cond_1
    :goto_0
    return-void

    .line 26
    :cond_2
    throw v0
.end method

.method public x()Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0}, Lv6;->u()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v0, Ljava/lang/String;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    iput-object v1, p0, Lv6;->l:Ljava/lang/Object;

    .line 13
    .line 14
    return-object v0

    .line 15
    :cond_0
    invoke-static {}, Loy;->d()V

    .line 16
    .line 17
    .line 18
    const/4 p0, 0x0

    .line 19
    return-object p0
.end method

.method public z(Ld51;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lv6;->l:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lqw0;

    .line 4
    .line 5
    iget-object v0, v0, Lqw0;->b:Ljava/util/ArrayList;

    .line 6
    .line 7
    iget-object v1, p1, Ld51;->a:Lc51;

    .line 8
    .line 9
    invoke-virtual {v1}, Lc51;->d()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    and-int/lit16 v1, v1, 0x207

    .line 14
    .line 15
    if-eqz v1, :cond_3

    .line 16
    .line 17
    iget-object p0, p0, Lv6;->j:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p0, Ljava/util/HashMap;

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    const/4 p1, 0x1

    .line 29
    sub-int/2addr p0, p1

    .line 30
    :goto_0
    if-ltz p0, :cond_3

    .line 31
    .line 32
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    check-cast v1, Lam0;

    .line 37
    .line 38
    iget v2, v1, Lam0;->c:I

    .line 39
    .line 40
    if-lez v2, :cond_0

    .line 41
    .line 42
    move v3, p1

    .line 43
    goto :goto_1

    .line 44
    :cond_0
    const/4 v3, 0x0

    .line 45
    :goto_1
    add-int/lit8 v2, v2, -0x1

    .line 46
    .line 47
    iput v2, v1, Lam0;->c:I

    .line 48
    .line 49
    if-eqz v3, :cond_2

    .line 50
    .line 51
    if-nez v2, :cond_2

    .line 52
    .line 53
    iget-object v1, v1, Lam0;->a:Ljava/util/ArrayList;

    .line 54
    .line 55
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    sub-int/2addr v2, p1

    .line 60
    if-gez v2, :cond_1

    .line 61
    .line 62
    goto :goto_2

    .line 63
    :cond_1
    invoke-static {v2, v1}, Lqt0;->g(ILjava/util/ArrayList;)Ljava/lang/ClassCastException;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    throw p0

    .line 68
    :cond_2
    :goto_2
    add-int/lit8 p0, p0, -0x1

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_3
    return-void
.end method
