.class public final Lcom/local/deepseekshell/AttachmentPicker;
.super Ljava/lang/Object;
.source "AttachmentPicker.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static intent(Ljava/lang/String;Z[Ljava/lang/String;)Landroid/content/Intent;
    .locals 5

    .line 35
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 36
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 37
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 38
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 39
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 40
    const-string p1, "android.intent.action.OPEN_DOCUMENT"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 41
    const/16 p0, 0x40

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 42
    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 43
    const/4 p1, 0x0

    if-eqz p2, :cond_2

    array-length v1, p2

    move v2, p1

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p2, v2

    .line 44
    if-eqz v3, :cond_1

    const-string v4, "[A-Za-z0-9.+*-]+/[A-Za-z0-9.+*-]+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 45
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 47
    :cond_2
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3

    new-array p1, p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    const-string p1, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 48
    :cond_3
    return-object v0
.end method

.method static synthetic lambda$launch$0(Landroid/app/Activity;Z[Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 31
    invoke-static {p4, p1, p2}, Lcom/local/deepseekshell/AttachmentPicker;->intent(Ljava/lang/String;Z[Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private static launch(Landroid/app/Activity;ZI[Ljava/lang/String;)V
    .locals 1

    .line 30
    new-instance v0, Lcom/local/deepseekshell/AttachmentPicker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p3, p2}, Lcom/local/deepseekshell/AttachmentPicker$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Z[Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/local/deepseekshell/ChooserFallback;->launch(Lcom/local/deepseekshell/ChooserFallback$Starter;)V

    .line 32
    return-void
.end method

.method public static openStream(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    nop

    .line 65
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    if-eqz v1, :cond_0

    return-object v1

    .line 69
    :cond_0
    move-object v1, v0

    goto :goto_0

    .line 67
    :catch_0
    move-exception v1

    .line 68
    nop

    .line 71
    :goto_0
    :try_start_1
    const-string v2, "image/*"

    invoke-virtual {p0, p1, v2, v0}, Landroid/content/ContentResolver;->openTypedAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    .line 72
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->createInputStream()Ljava/io/FileInputStream;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    .line 75
    :cond_1
    goto :goto_1

    .line 73
    :catch_1
    move-exception p0

    .line 74
    if-nez v1, :cond_2

    move-object v1, p0

    .line 76
    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    throw v1

    .line 77
    :cond_3
    new-instance p0, Ljava/io/FileNotFoundException;

    const-string p1, "\u6240\u9009\u9644\u4ef6\u65e0\u6cd5\u8bfb\u53d6\uff0c\u8bf7\u5c1d\u8bd5\u4ece\u7cfb\u7edf\u6587\u4ef6\u7ba1\u7406\u5668\u9009\u62e9"

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static parseResult(ILandroid/content/Intent;)[Landroid/net/Uri;
    .locals 5

    .line 82
    invoke-static {p0, p1}, Landroid/webkit/WebChromeClient$FileChooserParams;->parseResult(ILandroid/content/Intent;)[Landroid/net/Uri;

    move-result-object v0

    .line 83
    if-eqz v0, :cond_0

    array-length v1, v0

    if-lez v1, :cond_0

    return-object v0

    .line 84
    :cond_0
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p0, v0, :cond_7

    if-nez p1, :cond_1

    goto :goto_2

    .line 85
    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 86
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v0

    .line 87
    const/4 v2, 0x0

    if-eqz v0, :cond_3

    move v3, v2

    :goto_0
    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 88
    invoke-virtual {v0, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v4

    .line 89
    if-eqz v4, :cond_2

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 87
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 91
    :cond_3
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    :cond_4
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 93
    const-string v0, "android.intent.extra.STREAM"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    .line 94
    instance-of v0, p1, Landroid/net/Uri;

    if-eqz v0, :cond_5

    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    :cond_5
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_1

    :cond_6
    new-array p1, v2, [Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, [Landroid/net/Uri;

    :goto_1
    return-object v1

    .line 84
    :cond_7
    :goto_2
    return-object v1
.end method

.method public static safeQuery(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1

    .line 55
    :try_start_0
    invoke-virtual/range {p0 .. p5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 56
    :catch_0
    move-exception v0

    .line 57
    const/4 p0, 0x0

    return-object p0
.end method

.method public static start(Landroid/app/Activity;Landroid/webkit/WebChromeClient$FileChooserParams;I)V
    .locals 2

    .line 25
    invoke-virtual {p1}, Landroid/webkit/WebChromeClient$FileChooserParams;->getMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 26
    :goto_0
    invoke-virtual {p1}, Landroid/webkit/WebChromeClient$FileChooserParams;->getAcceptTypes()[Ljava/lang/String;

    move-result-object p1

    .line 25
    invoke-static {p0, v1, p2, p1}, Lcom/local/deepseekshell/AttachmentPicker;->launch(Landroid/app/Activity;ZI[Ljava/lang/String;)V

    .line 27
    return-void
.end method

.method public static start(Landroid/app/Activity;ZI)V
    .locals 1

    .line 21
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p0, p1, p2, v0}, Lcom/local/deepseekshell/AttachmentPicker;->launch(Landroid/app/Activity;ZI[Ljava/lang/String;)V

    .line 22
    return-void
.end method
