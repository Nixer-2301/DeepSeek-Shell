.class final Lcom/local/deepseekshell/LocalToolModules;
.super Ljava/lang/Object;
.source "LocalToolModules.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/local/deepseekshell/LocalToolModules$Module;
    }
.end annotation


# static fields
.field static final ALL:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/local/deepseekshell/LocalToolModules$Module;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 17
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/local/deepseekshell/LocalToolModules;->ALL:Ljava/util/LinkedHashMap;

    .line 20
    const-string v0, "apps"

    const-string v1, "device"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u8bbe\u5907\u4e0e\u5e94\u7528"

    const-string v3, "\u8bbe\u5907\u3001\u7535\u6c60\u3001\u7f51\u7edc\u3001\u97f3\u91cf\u4e0e\u5df2\u5b89\u88c5\u5e94\u7528\u67e5\u8be2"

    const-string v4, "\u624b\u673a\u80fd\u529b"

    invoke-static {v1, v2, v3, v4, v0}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 21
    const-string v0, "\u8fd1\u671f\u5e94\u7528\u6d3b\u52a8\u4e0e\u4f7f\u7528\u65f6\u957f\uff0c\u5171\u7528\u4e00\u5904\u6388\u6743"

    const-string v1, "usage"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u4f7f\u7528\u60c5\u51b5"

    invoke-static {v1, v3, v0, v4, v2}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 22
    const-string v0, "notifications"

    const-string v1, "media"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "notifications_media"

    const-string v2, "\u901a\u77e5\u4e0e\u5a92\u4f53"

    const-string v3, "\u67e5\u770b\u3001\u79fb\u9664\u901a\u77e5\uff0c\u4ee5\u53ca\u64ad\u653e\u3001\u6682\u505c\u3001\u5207\u6b4c\u7b49\u5a92\u4f53\u63a7\u5236"

    invoke-static {v1, v2, v3, v4, v0}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 23
    const-string v0, "contacts"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u8054\u7cfb\u4eba"

    const-string v3, "\u67e5\u627e\u3001\u65b0\u5efa\u3001\u4fee\u6539\u4e0e\u5220\u9664\u8054\u7cfb\u4eba"

    const-string v4, "\u901a\u8baf\u4e0e\u65e5\u7a0b"

    invoke-static {v0, v2, v3, v4, v1}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 24
    const-string v0, "sms"

    const-string v1, "phone"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "communications"

    const-string v2, "\u77ed\u4fe1\u4e0e\u7535\u8bdd"

    const-string v3, "\u8bfb\u53d6\u77ed\u4fe1\u3001\u76f4\u63a5\u53d1\u9001\u77ed\u4fe1\u4e0e\u76f4\u63a5\u62e8\u6253\u7535\u8bdd"

    invoke-static {v1, v2, v3, v4, v0}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 25
    const-string v0, "\u67e5\u770b\u65e5\u5386\u53ca\u65e5\u7a0b\uff0c\u65b0\u5efa\u3001\u4fee\u6539\u4e0e\u5220\u9664\u65e5\u7a0b"

    const-string v1, "calendar"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u65e5\u7a0b\u7ba1\u7406"

    invoke-static {v1, v3, v0, v4, v2}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 26
    const-string v0, "library"

    const-string v1, "files"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u6587\u4ef6\u4e0e\u5a92\u4f53\u5e93"

    const-string v3, "\u6d4f\u89c8\u6388\u6743\u76ee\u5f55\u3001\u8bfb\u5199\u6587\u672c\u3001\u7ba1\u7406\u6587\u4ef6\u53ca\u67e5\u770b\u5a92\u4f53\u4fe1\u606f"

    const-string v4, "\u5185\u5bb9\u4e0e\u8ba1\u7b97"

    invoke-static {v1, v2, v3, v4, v0}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 27
    const-string v0, "\u8bfb\u53d6\u6216\u590d\u5236\u6587\u5b57"

    const-string v1, "clipboard"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u526a\u8d34\u677f"

    invoke-static {v1, v3, v0, v4, v2}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 28
    const-string v0, "basic"

    const-string v1, "javascript"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "compute"

    const-string v2, "\u8ba1\u7b97\u4e0e\u811a\u672c"

    const-string v3, "\u65f6\u95f4\u3001\u6570\u5b66\u3001\u6587\u5b57\u7f16\u89e3\u7801\u3001\u6458\u8981\u6821\u9a8c\u4e0e\u9694\u79bb\u811a\u672c"

    invoke-static {v1, v2, v3, v4, v0}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 29
    const-string v0, "tts"

    const-string v1, "ask"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "interaction"

    const-string v2, "\u6717\u8bfb\u4e0e\u63d0\u95ee"

    const-string v3, "\u6717\u8bfb\u6216\u505c\u6b62\u6717\u8bfb\uff0c\u4ee5\u53ca\u5411\u4f60\u63d0\u95ee"

    invoke-static {v1, v2, v3, v4, v0}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 30
    const-string v0, "location"

    const-string v1, "sensors"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "environment"

    const-string v2, "\u4f4d\u7f6e\u4e0e\u4f20\u611f\u5668"

    const-string v3, "\u6700\u8fd1\u4f4d\u7f6e\u3001\u4f20\u611f\u5668\u5217\u8868\u4e0e\u77ed\u65f6\u91c7\u6837"

    const-string v4, "\u81ea\u52a8\u5316\u4e0e\u73af\u5883"

    invoke-static {v1, v2, v3, v4, v0}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 31
    const-string v0, "intents"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "launchers"

    const-string v2, "\u5e94\u7528\u4e0e\u7cfb\u7edf\u5165\u53e3"

    const-string v3, "\u7f51\u9875\u3001\u5e94\u7528\u3001\u5206\u4eab\u3001\u64b0\u5199\u6d88\u606f\u3001\u76f8\u673a\u3001\u95f9\u949f\u4e0e\u8bbe\u7f6e"

    invoke-static {v1, v2, v3, v4, v0}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 32
    const-string v0, "Root / Shizuku \u4e0b\u7684\u5c4f\u5e55\u3001\u5e94\u7528\u4e0e\u7cfb\u7edf\u64cd\u4f5c"

    const-string v1, "control"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u8bbe\u5907\u63a7\u5236"

    invoke-static {v1, v3, v0, v4, v2}, Lcom/local/deepseekshell/LocalToolModules;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 33
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static varargs add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 7

    .line 18
    sget-object v0, Lcom/local/deepseekshell/LocalToolModules;->ALL:Ljava/util/LinkedHashMap;

    new-instance v1, Lcom/local/deepseekshell/LocalToolModules$Module;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/local/deepseekshell/LocalToolModules$Module;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static set(Landroid/content/Context;Lcom/local/deepseekshell/LocalToolModules$Module;Z)V
    .locals 3

    .line 35
    const-string v0, "shell_local_tools_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 36
    iget-object p1, p1, Lcom/local/deepseekshell/LocalToolModules$Module;->tools:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/local/deepseekshell/LocalToolCatalog$Entry;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enabled."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/local/deepseekshell/LocalToolCatalog$Entry;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 37
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 38
    return-void

    .line 37
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u5de5\u5177\u5f00\u5173\u672a\u80fd\u4fdd\u5b58\uff0c\u8bf7\u91cd\u8bd5"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
