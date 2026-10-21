.class Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;
.implements Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PermissionCallback"
.end annotation


# instance fields
.field private mCallback:Lorg/mozilla/gecko/util/EventCallback;

.field private final mType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->mType:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->mCallback:Lorg/mozilla/gecko/util/EventCallback;

    .line 7
    .line 8
    return-void
.end method

.method private submit(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->mCallback:Lorg/mozilla/gecko/util/EventCallback;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->mCallback:Lorg/mozilla/gecko/util/EventCallback;

    .line 10
    .line 11
    :cond_0
    return-void
.end method


# virtual methods
.method public grant()V
    .locals 2

    .line 37
    const-string v0, "media"

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 38
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->submit(Ljava/lang/Object;)V

    return-void

    .line 39
    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public grant(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1
    const-string v0, "media"

    .line 2
    .line 3
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->mType:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 15
    .line 16
    .line 17
    const-string v1, "video"

    .line 18
    .line 19
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    const-string p1, "audio"

    .line 23
    .line 24
    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->u(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->submit(Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 32
    .line 33
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 34
    .line 35
    .line 36
    throw p0
.end method

.method public grant(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;)V
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 40
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->id:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p2, :cond_1

    iget-object v0, p2, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;->id:Ljava/lang/String;

    :cond_1
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->grant(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public reject()V
    .locals 1

    .line 1
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;->submit(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
