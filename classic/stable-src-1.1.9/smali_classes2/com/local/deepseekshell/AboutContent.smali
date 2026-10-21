.class public final Lcom/local/deepseekshell/AboutContent;
.super Ljava/lang/Object;
.source "AboutContent.java"


# static fields
.field private static final GROUP_KEYS:[Ljava/lang/String;

.field private static final GROUP_NAMES:[Ljava/lang/String;

.field private static final GROUP_NUMBERS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    const-string v0, "Nixer\u306eAI\u4ea4\u6d41\u7fa4"

    const-string v1, "Nixer\u306eAI\u4ea4\u6d412\u7fa4"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/local/deepseekshell/AboutContent;->GROUP_NAMES:[Ljava/lang/String;

    .line 19
    const-string v0, "1121692703"

    const-string v1, "1126866896"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/local/deepseekshell/AboutContent;->GROUP_NUMBERS:[Ljava/lang/String;

    .line 20
    const-string v0, "DLYTLq3A-i5qtFWZFYuLNli4GXQJNP7A"

    const-string v1, "0w9qZsevFBbALA7kkGvac6j3yOVgZpVG"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/local/deepseekshell/AboutContent;->GROUP_KEYS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static groupUri(I)Landroid/net/Uri;
    .locals 2

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mqqopensdkapi://bizAgent/qm/qr?url=http%3A%2F%2Fqm.qq.com%2Fcgi-bin%2Fqm%2Fqr%3Ffrom%3Dapp%26p%3Dandroid%26jump_from%3Dwebapi%26k%3D"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/local/deepseekshell/AboutContent;->GROUP_KEYS:[Ljava/lang/String;

    aget-object p0, v1, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method static joinGroup(Landroid/app/Activity;I)V
    .locals 3

    .line 54
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Lcom/local/deepseekshell/AboutContent;->groupUri(I)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    goto :goto_0

    .line 55
    :catch_0
    move-exception v0

    .line 56
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/local/deepseekshell/AboutContent;->GROUP_NAMES:[Ljava/lang/String;

    aget-object v1, v1, p1

    .line 57
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u672a\u80fd\u6253\u5f00 QQ\uff0c\u8bf7\u5728 QQ \u4e2d\u641c\u7d22\u7fa4\u53f7\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/local/deepseekshell/AboutContent;->GROUP_NUMBERS:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 58
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/local/deepseekshell/AboutContent$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/local/deepseekshell/AboutContent$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;I)V

    .line 59
    const-string p0, "\u590d\u5236\u7fa4\u53f7"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 65
    const-string p1, "\u5173\u95ed"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 66
    invoke-static {p0}, Lcom/local/deepseekshell/MiuiStyle;->applyDialog(Landroid/app/AlertDialog;)V

    .line 68
    :goto_0
    return-void
.end method

.method static synthetic lambda$joinGroup$0(Landroid/app/Activity;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 60
    const-string p2, "clipboard"

    invoke-virtual {p0, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/ClipboardManager;

    .line 61
    if-eqz p2, :cond_0

    .line 62
    sget-object p3, Lcom/local/deepseekshell/AboutContent;->GROUP_NUMBERS:[Ljava/lang/String;

    aget-object p1, p3, p1

    const-string p3, "QQ\u7fa4\u53f7"

    invoke-static {p3, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 63
    const-string p1, "\u7fa4\u53f7\u5df2\u590d\u5236"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 65
    :cond_0
    return-void
.end method

.method static synthetic lambda$view$0(Landroid/app/Activity;ILandroid/view/View;)V
    .locals 0

    .line 42
    invoke-static {p0, p1}, Lcom/local/deepseekshell/AboutContent;->joinGroup(Landroid/app/Activity;I)V

    return-void
.end method

.method public static text()Ljava/lang/String;
    .locals 1

    .line 70
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/local/deepseekshell/AboutContent;->text(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static text(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 75
    nop

    .line 76
    nop

    .line 77
    nop

    .line 78
    const-string v0, "1.2.0-dev-3"

    const-wide/16 v1, 0x90

    const/4 v3, 0x0

    if-eqz p0, :cond_2

    .line 80
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 81
    iget-object v5, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v5, :cond_0

    iget-object v0, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 82
    :cond_0
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    if-lt v5, v6, :cond_1

    invoke-virtual {v4}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v1

    goto :goto_0

    :cond_1
    iget v1, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v1, v1

    .line 83
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v4, ".dev"

    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 84
    :catch_0
    move-exception p0

    :goto_1
    nop

    .line 86
    :cond_2
    if-eqz v3, :cond_3

    const-string p0, "\u5f00\u53d1\u7248"

    goto :goto_2

    :cond_3
    const-string p0, "\u7a33\u5b9a\u7248"

    .line 87
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DeepSeek Shell Free"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_4

    const-string v5, " Dev"

    goto :goto_3

    :cond_4
    const-string v5, ""

    :goto_3
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u00b7 \u5185\u90e8\u7248\u672c "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n\u66f4\u65b0\u901a\u9053\uff1a"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 89
    if-eqz v3, :cond_5

    const-string v0, "Dev"

    goto :goto_4

    :cond_5
    const-string v0, "Stable"

    :goto_4
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n\nv1.2.0\u66f4\u65b0\u5185\u5bb9\n- \u63a5\u5165Shell\u4eba\u8bbe\u5e02\u573a\n- \u9690\u5f0f\u5de5\u5177\u8c03\u7528\n- API\u4e0b\u7684Web\u7aef\u601d\u8003\u5c55\u793a\u903b\u8f91\n- API\u9002\u914dDeepSeek\u7684\u641c\u7d22\u63a5\u53e3\uff08\u4ec5\u652f\u6301DeepSeek\u7aef\u70b9\uff09\n- \u589e\u52a0\u4e86\u6a21\u578b\u53ef\u8c03\u7528\u5de5\u5177\n- \u4f18\u5316\u8bbe\u7f6e\u9879\n- \u589e\u5f3a\u8bb0\u5fc6\u529f\u80fd\u53ca\u53ef\u89c6\u5316\u8bb0\u5fc6\n\n\u4ee5\u5f80\u66f4\u65b0\u5185\u5bb9\n- \u592a\u591a\u4e86\u61d2\u5f97\u5199\uff08doge\uff09\n\u53e6\u5916\uff0c\u66f4\u65b0\u5185\u5bb9\u5176\u5b9e\u6709\u8fd9\u7bc7\u66f4\u65b0\u5185\u5bb9.txt\n\u6211\u5e0c\u671b\u5e94\u7528\u591a\u4e00\u70b9\u6d3b\u4eba\u5473\uff0cGPT\u5728\u5199\u7684\u65f6\u5019\u611f\u89c9\u6beb\u65e0\u611f\u60c5\uff0c\u50cf\u662f\u4e2a\u673a\u5668\u4eba\u4e00\u6837\n\u8981\u662f\u80fd\u8ba9\u7528\u6237\u80fd\u5728\u7528\u8f6f\u4ef6\u7684\u8fc7\u7a0b\u4e2d\u4e3a\u8f6f\u4ef6\u7684\u8bbe\u8ba1\u800c\u7b11\n\u4ee5\u540e\u4f1a\u57cb\u5165\u5f88\u591a\u5f88\u591a\u7684\u5f69\u86cb\u548c\u597d\u73a9\u7684\u5185\u5bb9~\n\u4e0d\u8981\u62ff\u53bb\u552e\u5356\uff0c\u4e8c\u6539\u54e6\n\n\u4f7f\u7528\u8bf4\u660e\n\u2022 \u5b98\u7f51\u6a21\u5f0f\u8bbf\u95ee DeepSeek \u5b98\u7f51\uff0cAPI \u6a21\u5f0f\u8bbf\u95ee\u4f60\u914d\u7f6e\u7684 HTTPS \u63a5\u53e3\u3002\n\u2022 \u7528\u6237\u6d88\u606f\u548c\u5267\u60c5\u4f18\u5148\u4e8e\u540e\u53f0\u63d0\u793a\u8bcd\u3001SKILL \u547d\u4ee4\u8bf4\u660e\u4e0e\u8bb0\u5fc6\u3002\n\u2022 \u6570\u636e\u4fdd\u5b58\u5728\u5e94\u7528\u5185\uff1b\u8986\u76d6\u5b89\u88c5\u4f1a\u4fdd\u7559\u3002\u5378\u8f7d\u524d\u8bf7\u5bfc\u51fa\u5907\u4efd\u3002\n\u2022 \u66f4\u65b0\u68c0\u67e5\u53ea\u8bfb\u53d6\u7248\u672c\u5143\u6570\u636e\uff0c\u4e0d\u53d1\u9001 API Key \u6216\u804a\u5929\u5185\u5bb9\u3002\n\n\u63d0\u793a\u8bcd\u6765\u6e90\n\u6807\u51c6\u5927\u6a21\u578b\u5baa\u6cd5\uff1a\u7531 @Ulysses \u7f16\u5199\u3002\n\n\u5236\u4f5c@Nixer\n\u672c\u8f6f\u4ef6\u5b8c\u5168\u514d\u8d39"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 87
    return-object p0
.end method

.method public static view(Landroid/app/Activity;)Landroid/widget/LinearLayout;
    .locals 9

    .line 23
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 24
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 25
    const/16 v2, 0x12

    invoke-static {p0, v2}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v2

    .line 26
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 27
    invoke-static {p0}, Lcom/local/deepseekshell/AboutContent;->text(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41600000    # 14.0f

    sget v4, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    invoke-static {p0, v2, v3, v4}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 28
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 29
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 30
    const/high16 v1, 0x41800000    # 16.0f

    sget v2, Lcom/local/deepseekshell/MarketUi;->TEXT:I

    const-string v3, "\u4ea4\u6d41\u4e0e\u53cd\u9988"

    invoke-static {p0, v3, v1, v2}, Lcom/local/deepseekshell/MarketUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 31
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 32
    const/16 v5, 0x16

    invoke-static {p0, v5}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 33
    const/16 v5, 0x8

    invoke-static {p0, v5}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 34
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 35
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v6, Lcom/local/deepseekshell/AboutContent;->GROUP_KEYS:[Ljava/lang/String;

    array-length v6, v6

    if-ge v2, v6, :cond_0

    .line 36
    nop

    .line 37
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/local/deepseekshell/AboutContent;->GROUP_NAMES:[Ljava/lang/String;

    aget-object v7, v7, v2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/local/deepseekshell/AboutContent;->GROUP_NUMBERS:[Ljava/lang/String;

    aget-object v7, v7, v2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 \u70b9\u51fb\u52a0\u5165"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6, v1}, Lcom/local/deepseekshell/MarketUi;->action(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 38
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u52a0\u5165"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/local/deepseekshell/AboutContent;->GROUP_NAMES:[Ljava/lang/String;

    aget-object v8, v8, v2

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\uff0c\u7fa4\u53f7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/local/deepseekshell/AboutContent;->GROUP_NUMBERS:[Ljava/lang/String;

    aget-object v8, v8, v2

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 39
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 40
    invoke-static {p0, v5}, Lcom/local/deepseekshell/MarketUi;->dp(Landroid/content/Context;I)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 41
    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    new-instance v7, Lcom/local/deepseekshell/AboutContent$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0, v2}, Lcom/local/deepseekshell/AboutContent$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 35
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 44
    :cond_0
    return-object v0
.end method
