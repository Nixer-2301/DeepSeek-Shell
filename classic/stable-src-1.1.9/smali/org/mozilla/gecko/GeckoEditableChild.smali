.class public final Lorg/mozilla/gecko/GeckoEditableChild;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/gecko/IGeckoEditableChild;


# static fields
.field private static final DEBUG:Z = false

.field public static final FLAG_KEEP_CURRENT_COMPOSITION:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoEditableChild"

.field private static final NOTIFY_IME_TO_CANCEL_COMPOSITION:I = 0x9


# instance fields
.field private mCurrentTextLength:I

.field private final mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

.field private mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

.field private final mIsDefault:Z


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/IGeckoEditableParent;Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p2, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mIsDefault:Z

    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 9
    .line 10
    .line 11
    move-result-object p2

    .line 12
    const-class v0, Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-interface {p2, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 19
    .line 20
    .line 21
    move-result-object p2

    .line 22
    if-eqz p2, :cond_0

    .line 23
    .line 24
    iput-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    new-instance p2, Lnx;

    .line 28
    .line 29
    invoke-direct {p2, p0}, Lnx;-><init>(Lorg/mozilla/gecko/GeckoEditableChild;)V

    .line 30
    .line 31
    .line 32
    iput-object p2, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 33
    .line 34
    :goto_0
    if-eqz p1, :cond_1

    .line 35
    .line 36
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoEditableChild;->setParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    .line 37
    .line 38
    .line 39
    :cond_1
    return-void
.end method

.method private hasEditableParent()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const-string p0, "GeckoEditableChild"

    .line 8
    .line 9
    const-string v0, "No editable parent"

    .line 10
    .line 11
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    return p0
.end method

.method private notifyIME(I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/16 v0, 0x9

    .line 9
    .line 10
    if-ne p1, v0, :cond_1

    .line 11
    .line 12
    :goto_0
    return-void

    .line 13
    :cond_1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 14
    .line 15
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 16
    .line 17
    invoke-interface {v0, p0, p1}, Lorg/mozilla/gecko/IGeckoEditableParent;->notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :catch_0
    move-exception p0

    .line 22
    const-string p1, "GeckoEditableChild"

    .line 23
    .line 24
    const-string v0, "Remote call failed"

    .line 25
    .line 26
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method private notifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 9
    .line 10
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 11
    .line 12
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    move v3, p1

    .line 17
    move-object v4, p2

    .line 18
    move-object v5, p3

    .line 19
    move-object v6, p4

    .line 20
    move-object v7, p5

    .line 21
    move/from16 v8, p6

    .line 22
    .line 23
    move/from16 v9, p7

    .line 24
    .line 25
    invoke-interface/range {v1 .. v9}, Lorg/mozilla/gecko/IGeckoEditableParent;->notifyIMEContext(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :catch_0
    move-exception v0

    .line 30
    move-object p0, v0

    .line 31
    const-string p1, "GeckoEditableChild"

    .line 32
    .line 33
    const-string p2, "Remote call failed"

    .line 34
    .line 35
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method private onDefaultKeyEvent(Landroid/view/KeyEvent;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 9
    .line 10
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 11
    .line 12
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-interface {v0, p0, p1}, Lorg/mozilla/gecko/IGeckoEditableParent;->onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :catch_0
    move-exception p0

    .line 21
    const-string p1, "GeckoEditableChild"

    .line 22
    .line 23
    const-string v0, "Remote call failed"

    .line 24
    .line 25
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method private onSelectionChange(IIZ)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    .line 9
    .line 10
    if-ltz p1, :cond_1

    .line 11
    .line 12
    if-gt p1, v0, :cond_1

    .line 13
    .line 14
    if-ltz p2, :cond_1

    .line 15
    .line 16
    if-gt p2, v0, :cond_1

    .line 17
    .line 18
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 19
    .line 20
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 21
    .line 22
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {v0, p0, p1, p2, p3}, Lorg/mozilla/gecko/IGeckoEditableParent;->onSelectionChange(Landroid/os/IBinder;IIZ)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_1
    const-string p0, " to "

    .line 31
    .line 32
    const-string p3, ", length: "

    .line 33
    .line 34
    const-string v1, "invalid selection notification range: "

    .line 35
    .line 36
    invoke-static {p1, v1, p0, p3, p2}, Lyh;->o(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    const-string p1, "GeckoEditableChild"

    .line 48
    .line 49
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    .line 51
    .line 52
    const-string p0, "invalid selection notification range"

    .line 53
    .line 54
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method private onTextChange(Ljava/lang/CharSequence;IIIZ)V
    .locals 10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    goto/16 :goto_3

    .line 8
    .line 9
    :cond_0
    const-string v0, "GeckoEditableChild"

    .line 10
    .line 11
    if-ltz p2, :cond_6

    .line 12
    .line 13
    if-gt p2, p3, :cond_6

    .line 14
    .line 15
    iget v1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    .line 16
    .line 17
    if-le p3, v1, :cond_1

    .line 18
    .line 19
    move v2, v1

    .line 20
    goto :goto_0

    .line 21
    :cond_1
    move v2, p3

    .line 22
    :goto_0
    if-gt p3, v1, :cond_3

    .line 23
    .line 24
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    add-int/2addr v1, p2

    .line 29
    if-ne p4, v1, :cond_2

    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_2
    const-string p0, "newEnd does not match text: "

    .line 33
    .line 34
    const-string p3, " vs "

    .line 35
    .line 36
    invoke-static {p4, p0, p3}, Lyh;->n(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    add-int/2addr p1, p2

    .line 45
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    .line 54
    .line 55
    const-string p0, "newEnd does not match text"

    .line 56
    .line 57
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :cond_3
    :goto_1
    iget p4, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    .line 62
    .line 63
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    add-int/2addr v0, p2

    .line 68
    sub-int/2addr v0, v2

    .line 69
    add-int/2addr v0, p4

    .line 70
    iput v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mCurrentTextLength:I

    .line 71
    .line 72
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 73
    .line 74
    .line 75
    move-result p4

    .line 76
    if-nez p4, :cond_4

    .line 77
    .line 78
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 79
    .line 80
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 81
    .line 82
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    move-object v2, p1

    .line 87
    move v3, p2

    .line 88
    move v4, p3

    .line 89
    move v5, p5

    .line 90
    invoke-interface/range {v0 .. v5}, Lorg/mozilla/gecko/IGeckoEditableParent;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    .line 91
    .line 92
    .line 93
    return-void

    .line 94
    :cond_4
    move-object v2, p1

    .line 95
    move v3, p2

    .line 96
    move v4, p3

    .line 97
    move v5, p5

    .line 98
    const/4 p1, 0x0

    .line 99
    move v8, v4

    .line 100
    :goto_2
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    .line 101
    .line 102
    .line 103
    move-result p2

    .line 104
    if-ge p1, p2, :cond_5

    .line 105
    .line 106
    const/high16 p2, 0x10000

    .line 107
    .line 108
    add-int/2addr p2, p1

    .line 109
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    .line 110
    .line 111
    .line 112
    move-result p3

    .line 113
    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    .line 114
    .line 115
    .line 116
    move-result p2

    .line 117
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 118
    .line 119
    iget-object p3, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 120
    .line 121
    invoke-interface {p3}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 122
    .line 123
    .line 124
    move-result-object p3

    .line 125
    invoke-interface {v2, p1, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 126
    .line 127
    .line 128
    move-result-object v6

    .line 129
    add-int v7, v3, p1

    .line 130
    .line 131
    move v9, v5

    .line 132
    move-object v5, p3

    .line 133
    invoke-interface/range {v4 .. v9}, Lorg/mozilla/gecko/IGeckoEditableParent;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    .line 134
    .line 135
    .line 136
    move v5, v9

    .line 137
    add-int v8, v3, p2

    .line 138
    .line 139
    move p1, p2

    .line 140
    goto :goto_2

    .line 141
    :cond_5
    :goto_3
    return-void

    .line 142
    :cond_6
    move v3, p2

    .line 143
    move v4, p3

    .line 144
    new-instance p0, Ljava/lang/StringBuilder;

    .line 145
    .line 146
    const-string p1, "invalid text notification range: "

    .line 147
    .line 148
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    const-string p1, " to "

    .line 155
    .line 156
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 160
    .line 161
    .line 162
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    .line 168
    .line 169
    const-string p0, "invalid text notification range"

    .line 170
    .line 171
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    return-void
.end method

.method private setParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 2
    .line 3
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mIsDefault:Z

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    :try_start_0
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 8
    .line 9
    invoke-interface {p1, p0}, Lorg/mozilla/gecko/IGeckoEditableParent;->setDefaultChild(Lorg/mozilla/gecko/IGeckoEditableChild;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :catch_0
    move-exception p0

    .line 14
    const-string p1, "GeckoEditableChild"

    .line 15
    .line 16
    const-string v0, "Failed to set default child"

    .line 17
    .line 18
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 19
    .line 20
    .line 21
    :cond_0
    return-void
.end method

.method private updateCompositionRects([Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 9
    .line 10
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 11
    .line 12
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-interface {v0, p0, p1, p2}, Lorg/mozilla/gecko/IGeckoEditableParent;->updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :catch_0
    move-exception p0

    .line 21
    const-string p1, "GeckoEditableChild"

    .line 22
    .line 23
    const-string p2, "Remote call failed"

    .line 24
    .line 25
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    .line 27
    .line 28
    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 2
    .line 3
    if-eq v0, p0, :cond_0

    .line 4
    .line 5
    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoEditableChild;->hasEditableParent()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iget-object p0, p0, Lorg/mozilla/gecko/GeckoEditableChild;->mEditableParent:Lorg/mozilla/gecko/IGeckoEditableParent;

    .line 17
    .line 18
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :cond_1
    const/4 p0, 0x0

    .line 24
    return-object p0
.end method

.method public disposeNative()V
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 4
    .line 5
    .line 6
    throw p0
.end method

.method public native onImeAddCompositionRange(IIIIIZIII)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onImeInsertImage([BLjava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onImeReplaceText(IILjava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onImeRequestCommit()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onImeRequestCursorUpdates(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onImeSynchronize()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onImeUpdateComposition(III)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public native transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method
