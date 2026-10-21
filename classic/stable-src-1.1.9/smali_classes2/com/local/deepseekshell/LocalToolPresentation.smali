.class final Lcom/local/deepseekshell/LocalToolPresentation;
.super Ljava/lang/Object;
.source "LocalToolPresentation.java"


# static fields
.field private static final COPY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 8
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/LocalToolPresentation;->COPY:Ljava/util/Map;

    .line 11
    const-string v0, "\u8bbe\u5907\u4fe1\u606f"

    const-string v1, "\u4e86\u89e3\u624b\u673a\u578b\u53f7\u3001\u7cfb\u7edf\u7248\u672c\u3001\u8bed\u8a00\u4e0e\u5c4f\u5e55\u5c3a\u5bf8"

    const-string v2, "get_device_info"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    const-string v0, "\u7535\u6c60\u4e0e\u5185\u5b58"

    const-string v1, "\u67e5\u770b\u7535\u91cf\u3001\u5145\u7535\u72b6\u6001\u548c\u53ef\u7528\u5185\u5b58"

    const-string v2, "get_device_status"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    const-string v0, "\u5b58\u50a8\u7a7a\u95f4"

    const-string v1, "\u67e5\u770b\u8bbe\u5907\u5bb9\u91cf\u4e0e\u5269\u4f59\u7a7a\u95f4"

    const-string v2, "get_storage_info"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    const-string v0, "\u7f51\u7edc\u72b6\u6001"

    const-string v1, "\u67e5\u770b\u5f53\u524d\u8fde\u63a5\u7c7b\u578b\u4e0e\u7f51\u7edc\u53ef\u7528\u60c5\u51b5"

    const-string v2, "get_network_info"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    const-string v0, "\u58f0\u97f3\u72b6\u6001"

    const-string v1, "\u67e5\u770b\u97f3\u91cf\u4e0e\u94c3\u58f0\u6a21\u5f0f"

    const-string v2, "get_audio_state"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    const-string v0, "\u67e5\u627e\u5e94\u7528"

    const-string v1, "\u6309\u540d\u79f0\u67e5\u627e\u7cfb\u7edf\u5141\u8bb8\u67e5\u770b\u7684\u5df2\u5b89\u88c5\u5e94\u7528"

    const-string v2, "list_installed_apps"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    const-string v0, "\u5e94\u7528\u8be6\u60c5"

    const-string v1, "\u67e5\u770b\u6307\u5b9a\u5e94\u7528\u7684\u7248\u672c\u4e0e\u58f0\u660e\u6743\u9650"

    const-string v2, "get_app_details"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    const-string v0, "\u8fd1\u671f\u5e94\u7528\u6d3b\u52a8"

    const-string v1, "\u67e5\u770b\u6700\u8fd1\u7684\u524d\u53f0\u6d3b\u52a8\u4e0e\u53ef\u89c1\u8fdb\u7a0b"

    const-string v2, "get_app_activity"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    const-string v0, "\u5e94\u7528\u4f7f\u7528\u65f6\u957f"

    const-string v1, "\u6309\u5e94\u7528\u6c47\u603b\u6700\u8fd1\u51e0\u5929\u7684\u4f7f\u7528\u65f6\u95f4"

    const-string v2, "get_screen_time"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    const-string v0, "\u67e5\u627e\u8054\u7cfb\u4eba"

    const-string v1, "\u6309\u59d3\u540d\u6216\u53f7\u7801\u67e5\u8be2\u7535\u8bdd\u4e0e\u90ae\u7bb1"

    const-string v2, "query_contacts"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    const-string v0, "\u65b0\u5efa\u8054\u7cfb\u4eba"

    const-string v1, "\u5c06\u59d3\u540d\u3001\u7535\u8bdd\u4e0e\u90ae\u7bb1\u4fdd\u5b58\u5230\u901a\u8baf\u5f55"

    const-string v2, "contact_create"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    const-string v0, "\u4fee\u6539\u8054\u7cfb\u4eba"

    const-string v1, "\u66f4\u65b0\u6307\u5b9a\u8054\u7cfb\u4eba\u7684\u59d3\u540d\u4e0e\u8054\u7cfb\u65b9\u5f0f"

    const-string v2, "contact_update"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    const-string v0, "\u5220\u9664\u8054\u7cfb\u4eba"

    const-string v1, "\u4ece\u901a\u8baf\u5f55\u4e2d\u5220\u9664\u6307\u5b9a\u8054\u7cfb\u4eba"

    const-string v2, "contact_delete"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    const-string v0, "\u6700\u8fd1\u4f4d\u7f6e"

    const-string v1, "\u8bfb\u53d6\u7cfb\u7edf\u5df2\u6709\u7684\u4f4d\u7f6e\uff0c\u5e76\u6807\u6ce8\u65f6\u95f4\u4e0e\u7cbe\u5ea6"

    const-string v2, "get_device_location"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    const-string v0, "\u67e5\u770b\u5f53\u524d\u901a\u77e5"

    const-string v1, "\u8bfb\u53d6\u5f53\u524d\u901a\u77e5\uff1b\u9a8c\u8bc1\u7801\u6b63\u6587\u4f1a\u88ab\u906e\u853d"

    const-string v2, "get_current_notifications"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    const-string v0, "\u79fb\u9664\u901a\u77e5"

    const-string v1, "\u5173\u95ed\u6307\u5b9a\u7684\u5f53\u524d\u901a\u77e5\uff0c\u4e0d\u4fdd\u5b58\u901a\u77e5\u5386\u53f2"

    const-string v2, "notification_dismiss"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const-string v0, "\u6b63\u5728\u64ad\u653e"

    const-string v1, "\u67e5\u770b\u5f53\u524d\u5a92\u4f53\u4e0e\u64ad\u653e\u72b6\u6001"

    const-string v2, "get_current_media"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    const-string v0, "\u7ee7\u7eed\u64ad\u653e"

    const-string v1, "\u7ee7\u7eed\u5f53\u524d\u5a92\u4f53\u7684\u64ad\u653e"

    const-string v2, "media_play"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    const-string v0, "\u6682\u505c\u64ad\u653e"

    const-string v1, "\u6682\u505c\u5f53\u524d\u6b63\u5728\u64ad\u653e\u7684\u5a92\u4f53"

    const-string v2, "media_pause"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    const-string v0, "\u4e0b\u4e00\u9996"

    const-string v1, "\u5207\u6362\u5230\u4e0b\u4e00\u9879\u5a92\u4f53"

    const-string v2, "media_next"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    const-string v0, "\u4e0a\u4e00\u9996"

    const-string v1, "\u5207\u6362\u5230\u4e0a\u4e00\u9879\u5a92\u4f53"

    const-string v2, "media_previous"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    const-string v0, "\u505c\u6b62\u64ad\u653e"

    const-string v1, "\u505c\u6b62\u5f53\u524d\u5a92\u4f53\u7684\u64ad\u653e"

    const-string v2, "media_stop"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    const-string v0, "\u67e5\u770b\u65e5\u5386"

    const-string v1, "\u5217\u51fa\u8bbe\u5907\u4e0a\u53ef\u8bbf\u95ee\u7684\u65e5\u5386"

    const-string v2, "calendar_list"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    const-string v0, "\u67e5\u627e\u65e5\u7a0b"

    const-string v1, "\u67e5\u770b\u6307\u5b9a\u65f6\u95f4\u8303\u56f4\u5185\u7684\u65e5\u7a0b"

    const-string v2, "calendar_query"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    const-string v0, "\u65b0\u5efa\u65e5\u7a0b"

    const-string v1, "\u5c06\u6807\u9898\u3001\u65f6\u95f4\u4e0e\u5730\u70b9\u6dfb\u52a0\u5230\u65e5\u5386"

    const-string v2, "calendar_create"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const-string v0, "\u4fee\u6539\u65e5\u7a0b"

    const-string v1, "\u66f4\u65b0\u6307\u5b9a\u65e5\u7a0b\u7684\u6807\u9898\u4e0e\u65f6\u95f4"

    const-string v2, "calendar_update"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    const-string v0, "\u5220\u9664\u65e5\u7a0b"

    const-string v1, "\u4ece\u65e5\u5386\u4e2d\u5220\u9664\u6307\u5b9a\u65e5\u7a0b"

    const-string v2, "calendar_delete"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    const-string v0, "\u8bfb\u53d6\u526a\u8d34\u677f"

    const-string v1, "\u8bfb\u53d6\u5e94\u7528\u5728\u524d\u53f0\u65f6\u53ef\u8bbf\u95ee\u7684\u6587\u5b57"

    const-string v2, "clipboard_read"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    const-string v0, "\u590d\u5236\u6587\u5b57"

    const-string v1, "\u5c06\u6587\u5b57\u5199\u5165\u7cfb\u7edf\u526a\u8d34\u677f"

    const-string v2, "clipboard_write"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    const-string v0, "\u67e5\u627e\u5a92\u4f53\u6587\u4ef6"

    const-string v1, "\u67e5\u770b\u5df2\u6388\u6743\u7167\u7247\u3001\u89c6\u9891\u6216\u97f3\u9891\u7684\u4fe1\u606f\uff0c\u4e0d\u4e0a\u4f20\u6587\u4ef6"

    const-string v2, "query_media_library"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    const-string v0, "\u5df2\u6388\u6743\u6587\u4ef6\u5939"

    const-string v1, "\u67e5\u770b\u4f60\u901a\u8fc7\u7cfb\u7edf\u9009\u62e9\u5668\u6388\u6743\u7684\u6587\u4ef6\u5939"

    const-string v2, "file_roots"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    const-string v0, "\u6d4f\u89c8\u6587\u4ef6\u5939"

    const-string v1, "\u5217\u51fa\u5df2\u6388\u6743\u6587\u4ef6\u5939\u4e2d\u7684\u6587\u4ef6"

    const-string v2, "file_list"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    const-string v0, "\u6587\u4ef6\u4fe1\u606f"

    const-string v1, "\u67e5\u770b\u6587\u4ef6\u7684\u540d\u79f0\u3001\u5927\u5c0f\u4e0e\u4fee\u6539\u65f6\u95f4"

    const-string v2, "file_info"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const-string v0, "\u8bfb\u53d6\u6587\u672c\u6587\u4ef6"

    const-string v1, "\u8bfb\u53d6\u5df2\u6388\u6743\u6587\u4ef6\u5939\u4e2d\u7684\u6587\u672c\uff0c\u6700\u591a 16 KB"

    const-string v2, "file_read"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    const-string v0, "\u5199\u5165\u6587\u672c\u6587\u4ef6"

    const-string v1, "\u65b0\u5efa\u6216\u8986\u76d6\u5df2\u6388\u6743\u6587\u4ef6\u5939\u4e2d\u7684\u6587\u672c\u6587\u4ef6"

    const-string v2, "file_write"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    const-string v0, "\u65b0\u5efa\u6587\u4ef6\u5939"

    const-string v1, "\u5728\u5df2\u6388\u6743\u76ee\u5f55\u4e2d\u521b\u5efa\u4e00\u4e2a\u5b50\u6587\u4ef6\u5939"

    const-string v2, "file_mkdir"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    const-string v0, "\u91cd\u547d\u540d\u6587\u4ef6"

    const-string v1, "\u4fee\u6539\u5df2\u6388\u6743\u6587\u4ef6\u6216\u6587\u4ef6\u5939\u7684\u540d\u79f0"

    const-string v2, "file_rename"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    const-string v0, "\u5220\u9664\u6587\u4ef6"

    const-string v1, "\u5220\u9664\u5355\u4e2a\u6587\u4ef6\u6216\u7a7a\u6587\u4ef6\u5939\uff0c\u4e0d\u9012\u5f52\u5220\u9664"

    const-string v2, "file_delete"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const-string v0, "\u67e5\u770b\u4f20\u611f\u5668"

    const-string v1, "\u4e86\u89e3\u8bbe\u5907\u5177\u5907\u54ea\u4e9b\u4f20\u611f\u5668"

    const-string v2, "list_sensors"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    const-string v0, "\u8bfb\u53d6\u4f20\u611f\u5668"

    const-string v1, "\u77ed\u65f6\u8bfb\u53d6\u5149\u7167\u3001\u6c14\u538b\u3001\u8fd0\u52a8\u7b49\u8bbe\u5907\u652f\u6301\u7684\u6570\u636e"

    const-string v2, "read_device_sensor"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    const-string v0, "\u65f6\u95f4\u4e0e\u65f6\u533a"

    const-string v1, "\u83b7\u53d6\u5f53\u524d\u672c\u5730\u65f6\u95f4\u3001\u65f6\u533a\u4e0e\u65f6\u95f4\u6233"

    const-string v2, "get_time_info"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    const-string v0, "\u6570\u5b66\u8ba1\u7b97"

    const-string v1, "\u8ba1\u7b97\u56db\u5219\u8fd0\u7b97\u3001\u4e58\u65b9\u3001\u53d6\u4f59\u4e0e\u62ec\u53f7\u8868\u8fbe\u5f0f"

    const-string v2, "calculate"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    const-string v0, "\u6587\u5b57\u6458\u8981\u6821\u9a8c"

    const-string v1, "\u8ba1\u7b97\u6587\u5b57\u7684\u6821\u9a8c\u6458\u8981\uff1b\u8fd9\u4e0d\u662f\u52a0\u5bc6"

    const-string v2, "hash_text"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v0, "\u6587\u5b57\u7f16\u89e3\u7801"

    const-string v1, "\u8fdb\u884c Base64 \u6216\u7f51\u5740\u7f16\u7801\u4e0e\u89e3\u7801"

    const-string v2, "encode_text"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    const-string v0, "\u8fd0\u884c\u8ba1\u7b97\u811a\u672c"

    const-string v1, "\u5728\u9694\u79bb\u73af\u5883\u8ba1\u7b97\uff0c\u65e0\u6cd5\u8bbf\u95ee\u6587\u4ef6\u6216\u7f51\u7edc\uff0c\u9650\u65f6 2 \u79d2"

    const-string v2, "eval_javascript"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    const-string v0, "\u6717\u8bfb\u6587\u5b57"

    const-string v1, "\u4f7f\u7528\u7cfb\u7edf\u8bed\u97f3\u5f15\u64ce\uff1b\u90e8\u5206\u5f15\u64ce\u53ef\u80fd\u8054\u7f51"

    const-string v2, "text_to_speech"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    const-string v0, "\u505c\u6b62\u6717\u8bfb"

    const-string v1, "\u505c\u6b62\u672c\u5e94\u7528\u53d1\u8d77\u7684\u6587\u5b57\u6717\u8bfb"

    const-string v2, "stop_speech"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string v0, "\u5411\u4f60\u63d0\u95ee"

    const-string v1, "\u5f39\u51fa\u95ee\u9898\u5e76\u7b49\u5f85\u4f60\u7684\u56de\u590d\uff0c\u968f\u65f6\u53ef\u4ee5\u53d6\u6d88"

    const-string v2, "ask_user"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v0, "\u6253\u5f00\u7f51\u9875"

    const-string v1, "\u901a\u8fc7\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00\u7f51\u9875\u94fe\u63a5"

    const-string v2, "open_url"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v0, "\u6253\u5f00\u5e94\u7528"

    const-string v1, "\u542f\u52a8\u8bbe\u5907\u4e0a\u7684\u6307\u5b9a\u5e94\u7528"

    const-string v2, "open_app"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v0, "\u5206\u4eab\u6587\u5b57"

    const-string v1, "\u6253\u5f00\u7cfb\u7edf\u5206\u4eab\u9762\u677f\uff0c\u7531\u4f60\u9009\u62e9\u63a5\u6536\u65b9"

    const-string v2, "share_text"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v0, "\u6253\u5f00\u62e8\u53f7\u76d8"

    const-string v1, "\u586b\u5165\u53f7\u7801\uff0c\u7531\u4f60\u70b9\u51fb\u62e8\u6253"

    const-string v2, "dial_phone"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v0, "\u64b0\u5199\u77ed\u4fe1"

    const-string v1, "\u586b\u5165\u53f7\u7801\u4e0e\u6b63\u6587\uff0c\u7531\u4f60\u70b9\u51fb\u53d1\u9001"

    const-string v2, "compose_sms"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v0, "\u64b0\u5199\u90ae\u4ef6"

    const-string v1, "\u586b\u5165\u6536\u4ef6\u4eba\u3001\u4e3b\u9898\u4e0e\u6b63\u6587\uff0c\u7531\u4f60\u70b9\u51fb\u53d1\u9001"

    const-string v2, "compose_email"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    const-string v0, "\u8bbe\u7f6e\u95f9\u949f"

    const-string v1, "\u6253\u5f00\u7cfb\u7edf\u95f9\u949f\u521b\u5efa\u9875\u9762"

    const-string v2, "set_alarm"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    const-string v0, "\u8bbe\u7f6e\u5012\u8ba1\u65f6"

    const-string v1, "\u6253\u5f00\u7cfb\u7edf\u5012\u8ba1\u65f6\u521b\u5efa\u9875\u9762"

    const-string v2, "set_timer"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    const-string v0, "\u6253\u5f00\u76f8\u673a"

    const-string v1, "\u6253\u5f00\u7cfb\u7edf\u76f8\u673a\uff0c\u7531\u4f60\u5b8c\u6210\u62cd\u6444"

    const-string v2, "open_camera"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const-string v0, "\u6253\u5f00\u7cfb\u7edf\u8bbe\u7f6e"

    const-string v1, "\u8fdb\u5165\u7f51\u7edc\u3001\u663e\u793a\u3001\u58f0\u97f3\u7b49\u6307\u5b9a\u8bbe\u7f6e\u9875\u9762"

    const-string v2, "open_settings"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    const-string v0, "\u67e5\u627e\u77ed\u4fe1"

    const-string v1, "\u8bfb\u53d6\u6700\u8fd1\u7684\u5339\u914d\u77ed\u4fe1\uff0c\u5185\u5bb9\u4f1a\u53d1\u9001\u7ed9\u5f53\u524d\u6a21\u578b"

    const-string v2, "sms_query"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const-string v0, "\u76f4\u63a5\u53d1\u9001\u77ed\u4fe1"

    const-string v1, "\u786e\u8ba4\u53f7\u7801\u3001\u6b63\u6587\u4e0e SIM \u5361\u540e\u53d1\u9001\uff0c\u53ef\u80fd\u4ea7\u751f\u8d39\u7528"

    const-string v2, "sms_send"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    const-string v0, "\u76f4\u63a5\u62e8\u6253\u7535\u8bdd"

    const-string v1, "\u786e\u8ba4\u53f7\u7801\u540e\u53d1\u8d77\u547c\u53eb\uff0c\u53ef\u80fd\u4ea7\u751f\u8d39\u7528"

    const-string v2, "phone_call"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string v0, "\u63a7\u5236\u670d\u52a1\u72b6\u6001"

    const-string v1, "\u67e5\u770b\u4f60\u9009\u62e9\u7684 Root \u6216 Shizuku \u670d\u52a1\u72b6\u6001"

    const-string v2, "device_control_status"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    const-string v0, "\u5c4f\u5e55\u622a\u56fe"

    const-string v1, "\u622a\u56fe\u4ec5\u4fdd\u5b58\u5230\u672c\u673a\uff0c\u4e0d\u4f1a\u81ea\u52a8\u53d1\u9001\u56fe\u7247\u7ed9\u6a21\u578b"

    const-string v2, "device_screen_snapshot"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    const-string v0, "\u8bfb\u53d6\u5c4f\u5e55\u5185\u5bb9"

    const-string v1, "\u8bfb\u53d6\u5f53\u524d\u754c\u9762\u7684\u6587\u5b57\u4e0e\u63a7\u4ef6\u4f4d\u7f6e\uff0c\u53ef\u80fd\u542b\u9690\u79c1"

    const-string v2, "device_ui_hierarchy"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    const-string v0, "\u70b9\u51fb\u5c4f\u5e55"

    const-string v1, "\u6839\u636e\u521a\u8bfb\u53d6\u7684\u754c\u9762\u4f4d\u7f6e\uff0c\u70b9\u51fb\u6307\u5b9a\u5750\u6807"

    const-string v2, "device_tap"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    const-string v0, "\u6ed1\u52a8\u5c4f\u5e55"

    const-string v1, "\u5728\u6307\u5b9a\u4f4d\u7f6e\u4e4b\u95f4\u6ed1\u52a8\u5c4f\u5e55"

    const-string v2, "device_swipe"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string v0, "\u8f93\u5165\u6587\u5b57"

    const-string v1, "\u901a\u8fc7\u7cfb\u7edf\u8f93\u5165\u6587\u5b57\uff0c\u5b57\u7b26\u652f\u6301\u53d6\u51b3\u4e8e\u8bbe\u5907"

    const-string v2, "device_input_text"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    const-string v0, "\u6a21\u62df\u6309\u952e"

    const-string v1, "\u6267\u884c\u8fd4\u56de\u3001\u4e3b\u9875\u7b49\u7cfb\u7edf\u6309\u952e\u64cd\u4f5c"

    const-string v2, "device_keyevent"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v0, "\u6267\u884c\u7cfb\u7edf\u547d\u4ee4"

    const-string v1, "\u4f7f\u7528\u5df2\u9009\u7684\u63a7\u5236\u670d\u52a1\u6267\u884c\u547d\u4ee4\uff0c\u53ef\u80fd\u5f71\u54cd\u7cfb\u7edf\u4e0e\u6570\u636e"

    const-string v2, "device_shell"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string v0, "\u505c\u6b62\u5e94\u7528"

    const-string v1, "\u5f3a\u5236\u505c\u6b62\u6307\u5b9a\u5e94\u7528\u7684\u8fd0\u884c"

    const-string v2, "device_force_stop"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    const-string v0, "\u5b89\u88c5\u5e94\u7528"

    const-string v1, "\u5b89\u88c5\u8bbe\u5907\u4e0a\u5df2\u6709\u7684\u5b89\u88c5\u5305\uff0c\u7cfb\u7edf\u4ecd\u53ef\u80fd\u8981\u6c42\u786e\u8ba4"

    const-string v2, "device_install_apk"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    const-string v0, "\u5378\u8f7d\u5e94\u7528"

    const-string v1, "\u5378\u8f7d\u6307\u5b9a\u5e94\u7528\u53ca\u5176\u6570\u636e\uff0c\u4e0d\u5141\u8bb8\u5378\u8f7d Shell \u81ea\u8eab"

    const-string v2, "device_uninstall_app"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v0, "\u8bfb\u53d6\u7cfb\u7edf\u9009\u9879"

    const-string v1, "\u8bfb\u53d6\u6307\u5b9a\u7684\u7cfb\u7edf\u8bbe\u7f6e\u503c"

    const-string v2, "device_setting_read"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    const-string v0, "\u4fee\u6539\u7cfb\u7edf\u9009\u9879"

    const-string v1, "\u5199\u5165\u6307\u5b9a\u7cfb\u7edf\u8bbe\u7f6e\uff0c\u53ef\u80fd\u6539\u53d8\u8bbe\u5907\u884c\u4e3a"

    const-string v2, "device_setting_write"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    const-string v0, "\u8c03\u6574\u5a92\u4f53\u97f3\u91cf"

    const-string v1, "\u8bbe\u7f6e\u8bbe\u5907\u7684\u5a92\u4f53\u64ad\u653e\u97f3\u91cf"

    const-string v2, "device_set_volume"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    const-string v0, "\u8c03\u6574\u5c4f\u5e55\u4eae\u5ea6"

    const-string v1, "\u8bbe\u7f6e\u5c4f\u5e55\u4eae\u5ea6\uff0c\u5e76\u5173\u95ed\u81ea\u52a8\u4eae\u5ea6"

    const-string v2, "device_set_brightness"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    const-string v0, "\u5207\u6362\u65e0\u7ebf\u7f51\u7edc"

    const-string v1, "\u6253\u5f00\u6216\u5173\u95ed Wi-Fi \u8fde\u63a5"

    const-string v2, "device_wifi"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    const-string v0, "\u5207\u6362\u84dd\u7259"

    const-string v1, "\u6253\u5f00\u6216\u5173\u95ed\u8bbe\u5907\u7684\u84dd\u7259\u529f\u80fd"

    const-string v2, "device_bluetooth"

    invoke-static {v2, v0, v1}, Lcom/local/deepseekshell/LocalToolPresentation;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static arguments(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 51
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 95
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 96
    const-string v1, "query"

    const-string v2, "\u641c\u7d22\u5185\u5bb9"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v3

    const-string v1, "offset"

    const-string v2, "\u8d77\u59cb\u4f4d\u7f6e"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v4

    const-string v1, "limit"

    const-string v2, "\u6570\u91cf\u4e0a\u9650"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v5

    const-string v1, "package"

    const-string v2, "\u5e94\u7528\u5305\u540d"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v6

    const-string v1, "hours"

    const-string v2, "\u5c0f\u65f6\u6570"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v7

    const-string v1, "days"

    const-string v2, "\u5929\u6570"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v1, "name"

    const-string v2, "\u540d\u79f0"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v9

    const-string v1, "phone"

    const-string v2, "\u7535\u8bdd\u53f7\u7801"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v10

    const-string v1, "email"

    const-string v11, "\u90ae\u7bb1"

    filled-new-array {v1, v11}, [Ljava/lang/String;

    move-result-object v11

    const-string v1, "raw_contact_id"

    const-string v12, "\u8054\u7cfb\u4eba\u7f16\u53f7"

    filled-new-array {v1, v12}, [Ljava/lang/String;

    move-result-object v12

    const-string v1, "key"

    const-string v13, "\u76ee\u6807\u6807\u8bc6"

    filled-new-array {v1, v13}, [Ljava/lang/String;

    move-result-object v13

    const-string v1, "start_ms"

    const-string v14, "\u5f00\u59cb\u65f6\u95f4\uff08\u6beb\u79d2\u65f6\u95f4\u6233\uff09"

    filled-new-array {v1, v14}, [Ljava/lang/String;

    move-result-object v14

    const-string v1, "end_ms"

    const-string v15, "\u7ed3\u675f\u65f6\u95f4\uff08\u6beb\u79d2\u65f6\u95f4\u6233\uff09"

    filled-new-array {v1, v15}, [Ljava/lang/String;

    move-result-object v15

    const-string v1, "calendar_id"

    move-object/from16 v16, v3

    const-string v3, "\u65e5\u5386\u7f16\u53f7"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "title"

    move-object/from16 v17, v1

    const-string v1, "\u6807\u9898"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "description"

    move-object/from16 v18, v1

    const-string v1, "\u8bf4\u660e"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "location"

    move-object/from16 v19, v1

    const-string v1, "\u5730\u70b9"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "event_id"

    move-object/from16 v20, v1

    const-string v1, "\u65e5\u7a0b\u7f16\u53f7"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "text"

    move-object/from16 v21, v1

    const-string v1, "\u6587\u5b57\u5185\u5bb9"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "kind"

    move-object/from16 v22, v1

    const-string v1, "\u7c7b\u578b"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "root"

    move-object/from16 v23, v1

    const-string v1, "\u5df2\u6388\u6743\u7684\u76ee\u5f55"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "path"

    move-object/from16 v24, v1

    const-string v1, "\u6587\u4ef6\u8def\u5f84"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "expression"

    move-object/from16 v25, v1

    const-string v1, "\u8ba1\u7b97\u5f0f"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "algorithm"

    move-object/from16 v26, v1

    const-string v1, "\u6458\u8981\u7b97\u6cd5"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "mode"

    move-object/from16 v27, v1

    const-string v1, "\u5904\u7406\u65b9\u5f0f"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "code"

    move-object/from16 v28, v1

    const-string v1, "\u4ee3\u7801\u6216\u6309\u952e\u503c"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "question"

    move-object/from16 v29, v1

    const-string v1, "\u95ee\u9898"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "url"

    move-object/from16 v30, v1

    const-string v1, "\u7f51\u9875\u5730\u5740"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "number"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v31

    const-string v2, "to"

    const-string v3, "\u6536\u4ef6\u4eba"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v32

    const-string v2, "subject"

    const-string v3, "\u4e3b\u9898"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v33

    const-string v2, "hour"

    const-string v3, "\u5c0f\u65f6"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v34

    const-string v2, "minute"

    const-string v3, "\u5206\u949f"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v35

    const-string v2, "label"

    const-string v3, "\u5907\u6ce8"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v36

    const-string v2, "seconds"

    const-string v3, "\u79d2\u6570"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v37

    const-string v2, "page"

    const-string v3, "\u8bbe\u7f6e\u9875\u9762"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v38

    const-string v2, "subscription_id"

    const-string v3, "SIM \u5361\u8ba2\u9605\u7f16\u53f7"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v39

    const-string v2, "x"

    const-string v3, "\u6a2a\u5411\u5750\u6807"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v40

    const-string v2, "y"

    const-string v3, "\u7eb5\u5411\u5750\u6807"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v41

    const-string v2, "x1"

    const-string v3, "\u8d77\u70b9\u6a2a\u5750\u6807"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v42

    const-string v2, "y1"

    const-string v3, "\u8d77\u70b9\u7eb5\u5750\u6807"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v43

    const-string v2, "x2"

    const-string v3, "\u7ec8\u70b9\u6a2a\u5750\u6807"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v44

    const-string v2, "y2"

    const-string v3, "\u7ec8\u70b9\u7eb5\u5750\u6807"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v45

    const-string v2, "duration_ms"

    const-string v3, "\u6301\u7eed\u65f6\u95f4\uff08\u6beb\u79d2\uff09"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v46

    const-string v2, "command"

    const-string v3, "\u7cfb\u7edf\u547d\u4ee4"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v47

    const-string v2, "namespace"

    const-string v3, "\u7cfb\u7edf\u8bbe\u7f6e\u8303\u56f4"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v48

    const-string v2, "value"

    const-string v3, "\u8bbe\u7f6e\u503c"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v49

    const-string v2, "enabled"

    const-string v3, "\u662f\u5426\u5f00\u542f"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v50

    move-object/from16 v3, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v21

    move-object/from16 v21, v22

    move-object/from16 v22, v23

    move-object/from16 v23, v24

    move-object/from16 v24, v25

    move-object/from16 v25, v26

    move-object/from16 v26, v27

    move-object/from16 v27, v28

    move-object/from16 v28, v29

    move-object/from16 v29, v30

    move-object/from16 v30, v1

    filled-new-array/range {v3 .. v50}, [[Ljava/lang/String;

    move-result-object v1

    .line 97
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x30

    if-ge v3, v4, :cond_0

    aget-object v4, v1, v3

    aget-object v5, v4, v2

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 98
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 99
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move-object/from16 v4, p0

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :cond_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "\uff1a\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_2

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_2
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    :goto_2
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\n\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 100
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "\u672c\u6b21\u64cd\u4f5c\u6ca1\u6709\u989d\u5916\u53c2\u6570"

    goto :goto_3

    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_3
    return-object v0
.end method

.method static contains(Ljava/lang/String;)Z
    .locals 1

    .line 90
    sget-object v0, Lcom/local/deepseekshell/LocalToolPresentation;->COPY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static detail(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 92
    sget-object v0, Lcom/local/deepseekshell/LocalToolPresentation;->COPY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    if-nez p0, :cond_0

    const-string p0, "\u7531\u4f60\u51b3\u5b9a\u662f\u5426\u5141\u8bb8\u6a21\u578b\u4f7f\u7528\u6b64\u529f\u80fd"

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    aget-object p0, p0, v0

    :goto_0
    return-object p0
.end method

.method private static put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 9
    sget-object v0, Lcom/local/deepseekshell/LocalToolPresentation;->COPY:Ljava/util/Map;

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static title(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 91
    sget-object v0, Lcom/local/deepseekshell/LocalToolPresentation;->COPY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    if-nez p0, :cond_0

    const-string p0, "\u672c\u5730\u5de5\u5177"

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    :goto_0
    return-object p0
.end method
