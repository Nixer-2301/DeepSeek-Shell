.class Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "GeckoViewPrintDelegate"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;I)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    return-void
.end method

.method public static synthetic a(Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->lambda$onPrint$1(Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;Ljava/io/InputStream;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->lambda$onPrint$0(Ljava/io/InputStream;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic lambda$onPrint$0(Ljava/io/InputStream;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->onPrint(Ljava/io/InputStream;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$onPrint$1(Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    const-string v0, "GeckoView"

    .line 2
    .line 3
    const-string v1, "Could not create a content PDF to print."

    .line 4
    .line 5
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public onPrint(Ljava/io/InputStream;)V
    .locals 0

    .line 21
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method public onPrint(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdf()Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lorg/mozilla/geckoview/c;

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/c;-><init>(Ljava/lang/Object;I)V

    .line 9
    .line 10
    .line 11
    new-instance p0, Lorg/mozilla/geckoview/a;

    .line 12
    .line 13
    const/4 v1, 0x6

    .line 14
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/a;-><init>(I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1, v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 7
    .line 8
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoView;->c(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    const-string v2, "GeckoView"

    .line 13
    .line 14
    if-nez v1, :cond_0

    .line 15
    .line 16
    const-string p0, "Missing an activity context delegate, which is required for printing."

    .line 17
    .line 18
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    .line 20
    .line 21
    new-instance p0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    .line 22
    .line 23
    const/4 p1, -0x4

    .line 24
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;-><init>(I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 28
    .line 29
    .line 30
    return-object v0

    .line 31
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 32
    .line 33
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoView;->c(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-interface {v1}, Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;->getActivityContext()Landroid/content/Context;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    if-nez v1, :cond_1

    .line 42
    .line 43
    const-string p0, "An activity context is required for printing."

    .line 44
    .line 45
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    .line 47
    .line 48
    new-instance p0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    .line 49
    .line 50
    const/4 p1, -0x5

    .line 51
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;-><init>(I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 55
    .line 56
    .line 57
    return-object v0

    .line 58
    :cond_1
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 59
    .line 60
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoView;->c(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-interface {v1}, Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;->getActivityContext()Landroid/content/Context;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    const-string v2, "print"

    .line 69
    .line 70
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    check-cast v1, Landroid/print/PrintManager;

    .line 75
    .line 76
    new-instance v2, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

    .line 77
    .line 78
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 79
    .line 80
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-direct {v2, p1, p0, v0}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;-><init>(Ljava/io/InputStream;Landroid/content/Context;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 85
    .line 86
    .line 87
    const-string p0, "Firefox"

    .line 88
    .line 89
    const/4 p1, 0x0

    .line 90
    invoke-virtual {v1, p0, v2, p1}, Landroid/print/PrintManager;->print(Ljava/lang/String;Landroid/print/PrintDocumentAdapter;Landroid/print/PrintAttributes;)Landroid/print/PrintJob;

    .line 91
    .line 92
    .line 93
    return-object v0
.end method
