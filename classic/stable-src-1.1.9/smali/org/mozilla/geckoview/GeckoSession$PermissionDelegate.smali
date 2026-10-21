.class public interface abstract Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PermissionDelegate"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;
    }
.end annotation


# static fields
.field public static final PERMISSION_AUTOPLAY_AUDIBLE:I = 0x5

.field public static final PERMISSION_AUTOPLAY_INAUDIBLE:I = 0x4

.field public static final PERMISSION_DESKTOP_NOTIFICATION:I = 0x1

.field public static final PERMISSION_GEOLOCATION:I = 0x0

.field public static final PERMISSION_LOCAL_DEVICE_ACCESS:I = 0x9

.field public static final PERMISSION_LOCAL_NETWORK_ACCESS:I = 0xa

.field public static final PERMISSION_MEDIA_KEY_SYSTEM_ACCESS:I = 0x6

.field public static final PERMISSION_PERSISTENT_STORAGE:I = 0x2

.field public static final PERMISSION_STORAGE_ACCESS:I = 0x8

.field public static final PERMISSION_TRACKING:I = 0x7

.field public static final PERMISSION_XR:I = 0x3


# virtual methods
.method public onAndroidPermissionsRequest(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V
    .locals 0

    .line 1
    invoke-interface {p3}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;->reject()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public onContentPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 p0, 0x3

    .line 2
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public onMediaPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V
    .locals 0

    .line 1
    invoke-interface {p5}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;->reject()V

    .line 2
    .line 3
    .line 4
    return-void
.end method
