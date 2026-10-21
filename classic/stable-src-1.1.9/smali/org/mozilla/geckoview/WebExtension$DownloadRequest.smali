.class public Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadRequest"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;,
        Lorg/mozilla/geckoview/WebExtension$DownloadRequest$ConflictActionFlags;
    }
.end annotation


# static fields
.field public static final CONFLICT_ACTION_OVERWRITE:I = 0x1

.field public static final CONFLICT_ACTION_PROMPT:I = 0x2

.field public static final CONFLICT_ACTION_UNIQUIFY:I


# instance fields
.field public final allowHttpErrors:Z

.field public final conflictActionFlag:I

.field public final downloadFlags:I

.field public final filename:Ljava/lang/String;

.field public final request:Lorg/mozilla/geckoview/WebRequest;

.field public final saveAs:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->e(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Lorg/mozilla/geckoview/WebRequest;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->request:Lorg/mozilla/geckoview/WebRequest;

    .line 9
    .line 10
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->c(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->downloadFlags:I

    .line 15
    .line 16
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->d(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->filename:Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->b(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->conflictActionFlag:I

    .line 27
    .line 28
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->f(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->saveAs:Z

    .line 33
    .line 34
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->a(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->allowHttpErrors:Z

    .line 39
    .line 40
    return-void
.end method

.method public static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
    .locals 9

    .line 1
    const-string v0, "url"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    new-instance v2, Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 9
    .line 10
    invoke-direct {v2, v0}, Lorg/mozilla/geckoview/WebRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const-string v0, "method"

    .line 14
    .line 15
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/WebRequest$Builder;->method(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 22
    .line 23
    .line 24
    const-string v3, "POST"

    .line 25
    .line 26
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    const-string v0, "body"

    .line 33
    .line 34
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/WebRequest$Builder;->body(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 39
    .line 40
    .line 41
    :cond_0
    const-string v0, "headers"

    .line 42
    .line 43
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->g(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    const/4 v3, 0x0

    .line 48
    if-eqz v0, :cond_2

    .line 49
    .line 50
    array-length v4, v0

    .line 51
    move v5, v3

    .line 52
    :goto_0
    if-ge v5, v4, :cond_2

    .line 53
    .line 54
    aget-object v6, v0, v5

    .line 55
    .line 56
    const-string v7, "value"

    .line 57
    .line 58
    invoke-virtual {v6, v7, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v7

    .line 62
    if-nez v7, :cond_1

    .line 63
    .line 64
    const-string v7, "binaryValue"

    .line 65
    .line 66
    invoke-virtual {v6, v7, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v7

    .line 70
    :cond_1
    const-string v8, "name"

    .line 71
    .line 72
    invoke-virtual {v6, v8, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v6

    .line 76
    invoke-virtual {v2, v6, v7}, Lorg/mozilla/geckoview/WebRequest$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 77
    .line 78
    .line 79
    add-int/lit8 v5, v5, 0x1

    .line 80
    .line 81
    goto :goto_0

    .line 82
    :cond_2
    invoke-virtual {v2}, Lorg/mozilla/geckoview/WebRequest$Builder;->build()Lorg/mozilla/geckoview/WebRequest;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    const-string v2, "incognito"

    .line 87
    .line 88
    invoke-virtual {p0, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    if-eqz v2, :cond_3

    .line 93
    .line 94
    const/16 v2, 0x8

    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_3
    move v2, v3

    .line 98
    :goto_1
    const-string v4, "allowHttpErrors"

    .line 99
    .line 100
    invoke-virtual {p0, v4, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 101
    .line 102
    .line 103
    move-result v4

    .line 104
    const-string v5, "conflictAction"

    .line 105
    .line 106
    invoke-virtual {p0, v5, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v5

    .line 110
    if-eqz v5, :cond_6

    .line 111
    .line 112
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 113
    .line 114
    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v5

    .line 118
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    .line 120
    .line 121
    const-string v6, "prompt"

    .line 122
    .line 123
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v6

    .line 127
    if-nez v6, :cond_5

    .line 128
    .line 129
    const-string v6, "overwrite"

    .line 130
    .line 131
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v5

    .line 135
    if-nez v5, :cond_4

    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_4
    const/4 v5, 0x1

    .line 139
    goto :goto_3

    .line 140
    :cond_5
    const/4 v5, 0x2

    .line 141
    goto :goto_3

    .line 142
    :cond_6
    :goto_2
    move v5, v3

    .line 143
    :goto_3
    const-string v6, "saveAs"

    .line 144
    .line 145
    invoke-virtual {p0, v6, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 146
    .line 147
    .line 148
    move-result v3

    .line 149
    new-instance v6, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    .line 150
    .line 151
    invoke-direct {v6, v0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;-><init>(Lorg/mozilla/geckoview/WebRequest;)V

    .line 152
    .line 153
    .line 154
    const-string v0, "filename"

    .line 155
    .line 156
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    invoke-virtual {v6, p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->filename(Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->downloadFlags(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    .line 165
    .line 166
    .line 167
    move-result-object p0

    .line 168
    invoke-virtual {p0, v5}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->conflictAction(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    .line 169
    .line 170
    .line 171
    move-result-object p0

    .line 172
    invoke-virtual {p0, v3}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->saveAs(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    .line 173
    .line 174
    .line 175
    move-result-object p0

    .line 176
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->allowHttpErrors(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->build()Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    return-object p0
.end method
