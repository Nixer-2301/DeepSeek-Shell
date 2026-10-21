.class public Lorg/mozilla/geckoview/WebNotification;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/WebNotification;",
            ">;"
        }
    .end annotation
.end field

.field private static final IMAGE_URL_LENGTH_MAX:I = 0x96

.field private static final VERSION:I = 0x3


# instance fields
.field public final actions:[Lorg/mozilla/geckoview/WebNotificationAction;

.field public final imageUrl:Ljava/lang/String;

.field public final lang:Ljava/lang/String;

.field private final mCookie:Ljava/lang/String;

.field public final origin:Ljava/lang/String;

.field public final privateBrowsing:Z

.field public final requireInteraction:Z

.field public final silent:Z

.field public final source:Ljava/lang/String;

.field public final tag:Ljava/lang/String;

.field public final text:Ljava/lang/String;

.field public final textDirection:Ljava/lang/String;

.field public final title:Ljava/lang/String;

.field public final vibrate:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/WebNotification$1;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/WebNotification$1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lorg/mozilla/geckoview/WebNotification;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/4 v1, 0x1

    .line 9
    if-lt v0, v1, :cond_6

    .line 10
    .line 11
    const/4 v2, 0x3

    .line 12
    if-gt v0, v2, :cond_6

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->title:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 28
    .line 29
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    .line 34
    .line 35
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->text:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    .line 46
    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->textDirection:Ljava/lang/String;

    .line 52
    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->lang:Ljava/lang/String;

    .line 58
    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    const/4 v3, 0x0

    .line 64
    if-ne v2, v1, :cond_0

    .line 65
    .line 66
    move v2, v1

    .line 67
    goto :goto_0

    .line 68
    :cond_0
    move v2, v3

    .line 69
    :goto_0
    iput-boolean v2, p0, Lorg/mozilla/geckoview/WebNotification;->requireInteraction:Z

    .line 70
    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->source:Ljava/lang/String;

    .line 76
    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    if-ne v2, v1, :cond_1

    .line 82
    .line 83
    move v2, v1

    .line 84
    goto :goto_1

    .line 85
    :cond_1
    move v2, v3

    .line 86
    :goto_1
    iput-boolean v2, p0, Lorg/mozilla/geckoview/WebNotification;->silent:Z

    .line 87
    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    if-ne v2, v1, :cond_2

    .line 93
    .line 94
    move v2, v1

    .line 95
    goto :goto_2

    .line 96
    :cond_2
    move v2, v3

    .line 97
    :goto_2
    iput-boolean v2, p0, Lorg/mozilla/geckoview/WebNotification;->privateBrowsing:Z

    .line 98
    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    .line 100
    .line 101
    .line 102
    move-result-object v2

    .line 103
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->vibrate:[I

    .line 107
    .line 108
    const-string v2, ""

    .line 109
    .line 110
    if-ne v0, v1, :cond_3

    .line 111
    .line 112
    new-array p1, v3, [Lorg/mozilla/geckoview/WebNotificationAction;

    .line 113
    .line 114
    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->actions:[Lorg/mozilla/geckoview/WebNotificationAction;

    .line 115
    .line 116
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 117
    .line 118
    return-void

    .line 119
    :cond_3
    const-class v1, Lorg/mozilla/geckoview/WebNotificationAction;

    .line 120
    .line 121
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 122
    .line 123
    .line 124
    move-result-object v1

    .line 125
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 126
    .line 127
    const/16 v4, 0x22

    .line 128
    .line 129
    if-lt v3, v4, :cond_4

    .line 130
    .line 131
    invoke-static {p1, v1}, Lo1;->f(Landroid/os/Parcel;Ljava/lang/ClassLoader;)[Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v1

    .line 135
    check-cast v1, [Landroid/os/Parcelable;

    .line 136
    .line 137
    goto :goto_3

    .line 138
    :cond_4
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readParcelableArray(Ljava/lang/ClassLoader;)[Landroid/os/Parcelable;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    :goto_3
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    check-cast v1, [Landroid/os/Parcelable;

    .line 146
    .line 147
    array-length v3, v1

    .line 148
    const-class v4, [Lorg/mozilla/geckoview/WebNotificationAction;

    .line 149
    .line 150
    invoke-static {v1, v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v1

    .line 154
    check-cast v1, [Lorg/mozilla/geckoview/WebNotificationAction;

    .line 155
    .line 156
    iput-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->actions:[Lorg/mozilla/geckoview/WebNotificationAction;

    .line 157
    .line 158
    const/4 v1, 0x2

    .line 159
    if-ne v0, v1, :cond_5

    .line 160
    .line 161
    iput-object v2, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 162
    .line 163
    return-void

    .line 164
    :cond_5
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object p1

    .line 168
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 172
    .line 173
    return-void

    .line 174
    :cond_6
    new-instance p0, Landroid/os/ParcelFormatException;

    .line 175
    .line 176
    const-string p1, "Mismatched version: "

    .line 177
    .line 178
    const-string v1, " expected: 3"

    .line 179
    .line 180
    invoke-static {v0, p1, v1}, Lyh;->i(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object p1

    .line 184
    invoke-direct {p0, p1}, Landroid/os/ParcelFormatException;-><init>(Ljava/lang/String;)V

    .line 185
    .line 186
    .line 187
    throw p0
.end method

.method public synthetic constructor <init>(Landroid/os/Parcel;I)V
    .locals 0

    .line 203
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebNotification;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZZ[I[Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 190
    iput-object p3, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    .line 191
    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->title:Ljava/lang/String;

    .line 192
    iput-object p4, p0, Lorg/mozilla/geckoview/WebNotification;->text:Ljava/lang/String;

    .line 193
    iput-object p5, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    .line 194
    iput-object p6, p0, Lorg/mozilla/geckoview/WebNotification;->textDirection:Ljava/lang/String;

    .line 195
    iput-object p7, p0, Lorg/mozilla/geckoview/WebNotification;->lang:Ljava/lang/String;

    .line 196
    iput-boolean p8, p0, Lorg/mozilla/geckoview/WebNotification;->requireInteraction:Z

    .line 197
    invoke-virtual {p9}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p9, 0x0

    :cond_0
    iput-object p9, p0, Lorg/mozilla/geckoview/WebNotification;->source:Ljava/lang/String;

    .line 198
    iput-boolean p10, p0, Lorg/mozilla/geckoview/WebNotification;->silent:Z

    .line 199
    iput-object p12, p0, Lorg/mozilla/geckoview/WebNotification;->vibrate:[I

    .line 200
    iput-boolean p11, p0, Lorg/mozilla/geckoview/WebNotification;->privateBrowsing:Z

    .line 201
    array-length p1, p13

    const-class p2, [Lorg/mozilla/geckoview/WebNotificationAction;

    invoke-static {p13, p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/mozilla/geckoview/WebNotificationAction;

    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->actions:[Lorg/mozilla/geckoview/WebNotificationAction;

    .line 202
    iput-object p14, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public click()V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iget-object p0, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {v0, v1, p0}, Lorg/mozilla/gecko/GeckoAppShell;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public click(Ljava/lang/String;)V
    .locals 1

    .line 13
    invoke-static {}, Lux0;->c()V

    .line 14
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    iget-object p0, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    invoke-static {v0, p1, p0}, Lorg/mozilla/gecko/GeckoAppShell;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public dismiss()V
    .locals 1

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 5
    .line 6
    iget-object p0, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v0, p0}, Lorg/mozilla/gecko/GeckoAppShell;->h(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public show()V
    .locals 2

    .line 1
    invoke-static {}, Lux0;->c()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 5
    .line 6
    iget-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    .line 7
    .line 8
    iget-object p0, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v0, v1, p0}, Lorg/mozilla/gecko/GeckoAppShell;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 1
    const/4 p2, 0x3

    .line 2
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3
    .line 4
    .line 5
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->title:Ljava/lang/String;

    .line 6
    .line 7
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->text:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    .line 26
    .line 27
    if-eqz p2, :cond_0

    .line 28
    .line 29
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 30
    .line 31
    .line 32
    move-result p2

    .line 33
    const/16 v0, 0x96

    .line 34
    .line 35
    if-ge p2, v0, :cond_0

    .line 36
    .line 37
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    const-string p2, ""

    .line 44
    .line 45
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    :goto_0
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->textDirection:Ljava/lang/String;

    .line 49
    .line 50
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->lang:Ljava/lang/String;

    .line 54
    .line 55
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    iget-boolean p2, p0, Lorg/mozilla/geckoview/WebNotification;->requireInteraction:Z

    .line 59
    .line 60
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 61
    .line 62
    .line 63
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->source:Ljava/lang/String;

    .line 64
    .line 65
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    iget-boolean p2, p0, Lorg/mozilla/geckoview/WebNotification;->silent:Z

    .line 69
    .line 70
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    .line 72
    .line 73
    iget-boolean p2, p0, Lorg/mozilla/geckoview/WebNotification;->privateBrowsing:Z

    .line 74
    .line 75
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 76
    .line 77
    .line 78
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->vibrate:[I

    .line 79
    .line 80
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 81
    .line 82
    .line 83
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->actions:[Lorg/mozilla/geckoview/WebNotificationAction;

    .line 84
    .line 85
    const/4 v0, 0x0

    .line 86
    invoke-virtual {p1, p2, v0}, Landroid/os/Parcel;->writeParcelableArray([Landroid/os/Parcelable;I)V

    .line 87
    .line 88
    .line 89
    iget-object p0, p0, Lorg/mozilla/geckoview/WebNotification;->origin:Ljava/lang/String;

    .line 90
    .line 91
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    return-void
.end method
