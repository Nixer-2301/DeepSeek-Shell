.class public final Lcom/local/deepseekshell/LocalToolNotifications;
.super Landroid/service/notification/NotificationListenerService;
.source "LocalToolNotifications.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/LocalToolNotifications$State;
    }
.end annotation


# static fields
.field static volatile connected:Lcom/local/deepseekshell/LocalToolNotifications;


# instance fields
.field private volatile live:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    return-void
.end method

.method static authorizationIntent(Landroid/content/Context;)Landroid/content/Intent;
    .locals 3

    .line 32
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/local/deepseekshell/LocalToolNotifications;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p0

    const-string v1, ":settings:fragment_args_key"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method static authorized(Landroid/content/Context;)Z
    .locals 5

    .line 20
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lcom/local/deepseekshell/LocalToolNotifications;

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 21
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1b

    const/4 v3, 0x0

    if-lt v1, v2, :cond_0

    :try_start_0
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->isNotificationListenerAccessGranted(Landroid/content/ComponentName;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    return v3

    .line 22
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "enabled_notification_listeners"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 23
    if-eqz p0, :cond_2

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v3

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v4, p0, v2

    invoke-static {v4}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method static clip(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 35
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static evaluate(ZZZ)Lcom/local/deepseekshell/LocalToolNotifications$State;
    .locals 0

    .line 18
    if-nez p0, :cond_0

    sget-object p0, Lcom/local/deepseekshell/LocalToolNotifications$State;->NEEDS_AUTHORIZATION:Lcom/local/deepseekshell/LocalToolNotifications$State;

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    sget-object p0, Lcom/local/deepseekshell/LocalToolNotifications$State;->READY:Lcom/local/deepseekshell/LocalToolNotifications$State;

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/local/deepseekshell/LocalToolNotifications$State;->WAITING_FOR_SERVICE:Lcom/local/deepseekshell/LocalToolNotifications$State;

    :goto_0
    return-object p0
.end method

.method static listener(Landroid/content/Context;)Lcom/local/deepseekshell/LocalToolNotifications;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    sget-object v0, Lcom/local/deepseekshell/LocalToolNotifications;->connected:Lcom/local/deepseekshell/LocalToolNotifications;

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->state(Landroid/content/Context;)Lcom/local/deepseekshell/LocalToolNotifications$State;

    move-result-object v1

    sget-object v2, Lcom/local/deepseekshell/LocalToolNotifications$State;->READY:Lcom/local/deepseekshell/LocalToolNotifications$State;

    if-ne v1, v2, :cond_0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/local/deepseekshell/LocalToolNotifications;->connected:Lcom/local/deepseekshell/LocalToolNotifications;

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\uff0c\u8bf7\u5728\u672c\u5730\u5de5\u5177\u4e2d\u914d\u7f6e\uff1b\u4e0d\u4f1a\u628a\u672a\u8fde\u63a5\u5f53\u4f5c\u6ca1\u6709\u901a\u77e5"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static rebind(Landroid/content/Context;)V
    .locals 2

    .line 31
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lcom/local/deepseekshell/LocalToolNotifications;

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v0}, Landroid/service/notification/NotificationListenerService;->requestRebind(Landroid/content/ComponentName;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    return-void
.end method

.method static snapshot(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->listener(Landroid/content/Context;)Lcom/local/deepseekshell/LocalToolNotifications;

    move-result-object p0

    invoke-virtual {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object p0

    if-eqz p0, :cond_5

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p0, v2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/16 v5, 0x1e

    if-lt v4, v5, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v4

    iget-object v5, v4, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v6, "android.title"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v4, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    iget-object v4, v4, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v8, "android.text"

    invoke-virtual {v4, v8, v7}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    const-string v7, "android.bigText"

    invoke-virtual {v6, v7, v4}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "(?is).*(\u9a8c\u8bc1\u7801|verification code|one.?time|OTP|\u6821\u9a8c\u7801).*"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "key"

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "package"

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v6, :cond_2

    const-string v5, "\u9a8c\u8bc1\u7801\u901a\u77e5\uff08\u5df2\u906e\u853d\uff09"

    goto :goto_1

    :cond_2
    const/16 v8, 0xa0

    invoke-static {v5, v8}, Lcom/local/deepseekshell/LocalToolNotifications;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    :goto_1
    const-string v8, "title"

    invoke-virtual {v7, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v6, :cond_3

    const-string v4, "[\u79c1\u5bc6\u9a8c\u8bc1\u7801\u5df2\u906e\u853d]"

    goto :goto_2

    :cond_3
    const/16 v6, 0x3e8

    invoke-static {v4, v6}, Lcom/local/deepseekshell/LocalToolNotifications;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    :goto_2
    const-string v6, "text"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "timestamp_ms"

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v6

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_4
    :goto_4
    invoke-static {}, Lcom/local/deepseekshell/LocalToolData;->ok()Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "items"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_5
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u7cfb\u7edf\u6ca1\u6709\u8fd4\u56de\u901a\u77e5\u5feb\u7167"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static state(Landroid/content/Context;)Lcom/local/deepseekshell/LocalToolNotifications$State;
    .locals 4

    .line 26
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->authorized(Landroid/content/Context;)Z

    move-result p0

    sget-object v0, Lcom/local/deepseekshell/LocalToolNotifications;->connected:Lcom/local/deepseekshell/LocalToolNotifications;

    .line 27
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p0, :cond_1

    if-eqz v0, :cond_1

    iget-boolean v3, v0, Lcom/local/deepseekshell/LocalToolNotifications;->live:Z

    if-eqz v3, :cond_1

    :try_start_0
    invoke-virtual {v0}, Lcom/local/deepseekshell/LocalToolNotifications;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    goto :goto_0

    :catch_0
    move-exception v3

    .line 28
    :cond_1
    move v3, v2

    :goto_0
    if-eqz v0, :cond_2

    iget-boolean v0, v0, Lcom/local/deepseekshell/LocalToolNotifications;->live:Z

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-static {p0, v1, v3}, Lcom/local/deepseekshell/LocalToolNotifications;->evaluate(ZZZ)Lcom/local/deepseekshell/LocalToolNotifications$State;

    move-result-object p0

    return-object p0
.end method

.method static status(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 30
    invoke-static {p0}, Lcom/local/deepseekshell/LocalToolNotifications;->state(Landroid/content/Context;)Lcom/local/deepseekshell/LocalToolNotifications$State;

    move-result-object p0

    sget-object v0, Lcom/local/deepseekshell/LocalToolNotifications$State;->READY:Lcom/local/deepseekshell/LocalToolNotifications$State;

    if-ne p0, v0, :cond_0

    const-string p0, "\u76d1\u542c\u670d\u52a1\u5df2\u5c31\u7eea"

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/local/deepseekshell/LocalToolNotifications$State;->NEEDS_AUTHORIZATION:Lcom/local/deepseekshell/LocalToolNotifications$State;

    if-ne p0, v0, :cond_1

    const-string p0, "\u9700\u8981\u901a\u77e5\u8bbf\u95ee\u6388\u6743"

    goto :goto_0

    :cond_1
    const-string p0, "\u5df2\u6388\u6743\uff0c\u7b49\u5f85\u76d1\u542c\u670d\u52a1\u8fde\u63a5"

    :goto_0
    return-object p0
.end method


# virtual methods
.method public onDestroy()V
    .locals 1

    .line 16
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/local/deepseekshell/LocalToolNotifications;->live:Z

    sget-object v0, Lcom/local/deepseekshell/LocalToolNotifications;->connected:Lcom/local/deepseekshell/LocalToolNotifications;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/local/deepseekshell/LocalToolNotifications;->connected:Lcom/local/deepseekshell/LocalToolNotifications;

    :cond_0
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onDestroy()V

    return-void
.end method

.method public onListenerConnected()V
    .locals 1

    .line 14
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onListenerConnected()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/local/deepseekshell/LocalToolNotifications;->live:Z

    sput-object p0, Lcom/local/deepseekshell/LocalToolNotifications;->connected:Lcom/local/deepseekshell/LocalToolNotifications;

    return-void
.end method

.method public onListenerDisconnected()V
    .locals 1

    .line 15
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/local/deepseekshell/LocalToolNotifications;->live:Z

    sget-object v0, Lcom/local/deepseekshell/LocalToolNotifications;->connected:Lcom/local/deepseekshell/LocalToolNotifications;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/local/deepseekshell/LocalToolNotifications;->connected:Lcom/local/deepseekshell/LocalToolNotifications;

    :cond_0
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onListenerDisconnected()V

    return-void
.end method
