.class public final Lm61;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lm61;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/os/Looper;Lgr;Ljava/lang/Object;Le00;Lf00;)Lzz;
    .locals 9

    .line 1
    iget p0, p0, Lm61;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    :pswitch_0
    move-object v5, p5

    .line 7
    check-cast v5, Lr61;

    .line 8
    .line 9
    move-object v6, p6

    .line 10
    check-cast v6, Lr61;

    .line 11
    .line 12
    packed-switch p0, :pswitch_data_1

    .line 13
    .line 14
    .line 15
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 16
    .line 17
    const-string p1, "buildClient must be implemented"

    .line 18
    .line 19
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p0

    .line 23
    :pswitch_1
    move-object v4, p4

    .line 24
    check-cast v4, Lcx0;

    .line 25
    .line 26
    new-instance v0, Lu71;

    .line 27
    .line 28
    move-object v1, p1

    .line 29
    move-object v2, p2

    .line 30
    move-object v3, p3

    .line 31
    invoke-direct/range {v0 .. v6}, Lu71;-><init>(Landroid/content/Context;Landroid/os/Looper;Lgr;Lcx0;Lr61;Lr61;)V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :pswitch_2
    move-object v1, p1

    .line 36
    move-object v2, p2

    .line 37
    move-object p5, v5

    .line 38
    move-object v5, p3

    .line 39
    check-cast p4, Lf4;

    .line 40
    .line 41
    new-instance v0, Lz71;

    .line 42
    .line 43
    const/16 v3, 0x134

    .line 44
    .line 45
    const/4 v7, 0x0

    .line 46
    move-object v4, v5

    .line 47
    move-object v5, p5

    .line 48
    invoke-direct/range {v0 .. v7}, Lzz;-><init>(Landroid/content/Context;Landroid/os/Looper;ILgr;Le00;Lf00;I)V

    .line 49
    .line 50
    .line 51
    :goto_0
    return-object v0

    .line 52
    :pswitch_3
    move-object v1, p1

    .line 53
    move-object v2, p2

    .line 54
    move-object v5, p3

    .line 55
    check-cast p4, Lf4;

    .line 56
    .line 57
    new-instance v1, Lro2;

    .line 58
    .line 59
    const/16 v4, 0x95

    .line 60
    .line 61
    const/4 v8, 0x0

    .line 62
    move-object v6, p5

    .line 63
    move-object v7, p6

    .line 64
    move-object v3, v2

    .line 65
    move-object v2, p1

    .line 66
    invoke-direct/range {v1 .. v8}, Lzz;-><init>(Landroid/content/Context;Landroid/os/Looper;ILgr;Le00;Lf00;I)V

    .line 67
    .line 68
    .line 69
    return-object v1

    .line 70
    :pswitch_4
    move-object v1, p1

    .line 71
    move-object v2, p2

    .line 72
    move-object v5, p3

    .line 73
    move-object v6, p5

    .line 74
    move-object v7, p6

    .line 75
    check-cast p4, Lf4;

    .line 76
    .line 77
    new-instance v1, Lbx1;

    .line 78
    .line 79
    const/16 v4, 0x33

    .line 80
    .line 81
    const/4 v8, 0x0

    .line 82
    move-object v3, v2

    .line 83
    move-object v2, p1

    .line 84
    invoke-direct/range {v1 .. v8}, Lzz;-><init>(Landroid/content/Context;Landroid/os/Looper;ILgr;Le00;Lf00;I)V

    .line 85
    .line 86
    .line 87
    return-object v1

    .line 88
    :pswitch_5
    invoke-static {p4}, Lyh;->e(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    throw p0

    .line 93
    :pswitch_6
    move-object v1, p1

    .line 94
    move-object v2, p2

    .line 95
    move-object v5, p3

    .line 96
    move-object v6, p5

    .line 97
    move-object v7, p6

    .line 98
    check-cast p4, Lts0;

    .line 99
    .line 100
    new-instance p0, Lss0;

    .line 101
    .line 102
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    .line 104
    .line 105
    iget-object p1, v5, Lgr;->o:Ljava/lang/Object;

    .line 106
    .line 107
    check-cast p1, Ljava/lang/Integer;

    .line 108
    .line 109
    new-instance p4, Landroid/os/Bundle;

    .line 110
    .line 111
    invoke-direct {p4}, Landroid/os/Bundle;-><init>()V

    .line 112
    .line 113
    .line 114
    const-string p2, "com.google.android.gms.signin.internal.clientRequestedAccount"

    .line 115
    .line 116
    const/4 p3, 0x0

    .line 117
    invoke-virtual {p4, p2, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 118
    .line 119
    .line 120
    if-eqz p1, :cond_0

    .line 121
    .line 122
    const-string p2, "com.google.android.gms.common.internal.ClientSettings.sessionId"

    .line 123
    .line 124
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 125
    .line 126
    .line 127
    move-result p1

    .line 128
    invoke-virtual {p4, p2, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 129
    .line 130
    .line 131
    :cond_0
    const-string p1, "com.google.android.gms.signin.internal.offlineAccessRequested"

    .line 132
    .line 133
    const/4 p2, 0x0

    .line 134
    invoke-virtual {p4, p1, p2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 135
    .line 136
    .line 137
    const-string p1, "com.google.android.gms.signin.internal.idTokenRequested"

    .line 138
    .line 139
    invoke-virtual {p4, p1, p2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 140
    .line 141
    .line 142
    const-string p1, "com.google.android.gms.signin.internal.serverClientId"

    .line 143
    .line 144
    invoke-virtual {p4, p1, p3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    .line 146
    .line 147
    const-string p1, "com.google.android.gms.signin.internal.usePromptModeForAuthCode"

    .line 148
    .line 149
    const/4 p5, 0x1

    .line 150
    invoke-virtual {p4, p1, p5}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 151
    .line 152
    .line 153
    const-string p1, "com.google.android.gms.signin.internal.forceCodeForRefreshToken"

    .line 154
    .line 155
    invoke-virtual {p4, p1, p2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 156
    .line 157
    .line 158
    const-string p1, "com.google.android.gms.signin.internal.hostedDomain"

    .line 159
    .line 160
    invoke-virtual {p4, p1, p3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    const-string p1, "com.google.android.gms.signin.internal.logSessionId"

    .line 164
    .line 165
    invoke-virtual {p4, p1, p3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    const-string p1, "com.google.android.gms.signin.internal.waitForAccessTokenRefresh"

    .line 169
    .line 170
    invoke-virtual {p4, p1, p2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 171
    .line 172
    .line 173
    move-object p1, v1

    .line 174
    move-object p2, v2

    .line 175
    move-object p3, v5

    .line 176
    move-object p5, v6

    .line 177
    move-object p6, v7

    .line 178
    invoke-direct/range {p0 .. p6}, Lss0;-><init>(Landroid/content/Context;Landroid/os/Looper;Lgr;Landroid/os/Bundle;Le00;Lf00;)V

    .line 179
    .line 180
    .line 181
    return-object p0

    .line 182
    nop

    .line 183
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_3
    .end packed-switch

    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
