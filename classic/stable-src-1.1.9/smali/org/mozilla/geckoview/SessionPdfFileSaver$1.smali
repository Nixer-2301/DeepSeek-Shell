.class Lorg/mozilla/geckoview/SessionPdfFileSaver$1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/SessionPdfFileSaver;->createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/GeckoResult$OnValueListener<",
        "Lorg/mozilla/geckoview/WebResponse;",
        "Lorg/mozilla/geckoview/WebResponse;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$filename:Ljava/lang/String;

.field final synthetic val$originalUrl:Ljava/lang/String;

.field final synthetic val$requestExternalApp:Z

.field final synthetic val$skipConfirmation:Z

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$originalUrl:Ljava/lang/String;

    .line 2
    .line 3
    iput-object p2, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$url:Ljava/lang/String;

    .line 4
    .line 5
    iput-boolean p3, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$skipConfirmation:Z

    .line 6
    .line 7
    iput-boolean p4, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$requestExternalApp:Z

    .line 8
    .line 9
    iput-object p5, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$filename:Ljava/lang/String;

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public bridge synthetic onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 94
    check-cast p1, Lorg/mozilla/geckoview/WebResponse;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->onValue(Lorg/mozilla/geckoview/WebResponse;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public onValue(Lorg/mozilla/geckoview/WebResponse;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebResponse;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 1
    iget v0, p1, Lorg/mozilla/geckoview/WebResponse;->statusCode:I

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    const/16 v0, 0xc8

    .line 7
    .line 8
    :goto_0
    new-instance v1, Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 9
    .line 10
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$originalUrl:Ljava/lang/String;

    .line 11
    .line 12
    const-string v3, "content://"

    .line 13
    .line 14
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$url:Ljava/lang/String;

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$originalUrl:Ljava/lang/String;

    .line 24
    .line 25
    :goto_1
    invoke-direct {v1, v2}, Lorg/mozilla/geckoview/WebResponse$Builder;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/WebResponse$Builder;->statusCode(I)Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iget-object p1, p1, Lorg/mozilla/geckoview/WebResponse;->body:Ljava/io/InputStream;

    .line 33
    .line 34
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebResponse$Builder;->body(Ljava/io/InputStream;)Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    iget-boolean v0, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$skipConfirmation:Z

    .line 39
    .line 40
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebResponse$Builder;->skipConfirmation(Z)Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    iget-boolean v0, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$requestExternalApp:Z

    .line 45
    .line 46
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebResponse$Builder;->requestExternalApp(Z)Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    const-string v0, "Content-Type"

    .line 51
    .line 52
    const-string v1, "application/pdf"

    .line 53
    .line 54
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/WebResponse$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    .line 59
    .line 60
    const-string v1, "attachment; filename=\""

    .line 61
    .line 62
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    iget-object p0, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;->val$filename:Ljava/lang/String;

    .line 66
    .line 67
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string p0, "\""

    .line 71
    .line 72
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    const-string v0, "Content-Disposition"

    .line 80
    .line 81
    invoke-virtual {p1, v0, p0}, Lorg/mozilla/geckoview/WebResponse$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebResponse$Builder;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebResponse$Builder;->build()Lorg/mozilla/geckoview/WebResponse;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    return-object p0
.end method
