.class Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mAllowHttpErrors:Z

.field private mConflictActionFlag:I

.field private mDownloadFlags:I

.field private mFilename:Ljava/lang/String;

.field private final mRequest:Lorg/mozilla/geckoview/WebRequest;

.field private mSaveAs:Z


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebRequest;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mDownloadFlags:I

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    iput-object v1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mFilename:Ljava/lang/String;

    .line 9
    .line 10
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mConflictActionFlag:I

    .line 11
    .line 12
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mSaveAs:Z

    .line 13
    .line 14
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mAllowHttpErrors:Z

    .line 15
    .line 16
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mRequest:Lorg/mozilla/geckoview/WebRequest;

    .line 17
    .line 18
    return-void
.end method

.method public static bridge synthetic a(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mAllowHttpErrors:Z

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic b(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mConflictActionFlag:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic c(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mDownloadFlags:I

    .line 2
    .line 3
    return p0
.end method

.method public static bridge synthetic d(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mFilename:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic e(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Lorg/mozilla/geckoview/WebRequest;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mRequest:Lorg/mozilla/geckoview/WebRequest;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic f(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mSaveAs:Z

    .line 2
    .line 3
    return p0
.end method


# virtual methods
.method public allowHttpErrors(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mAllowHttpErrors:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
    .locals 1

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;-><init>(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public conflictAction(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mConflictActionFlag:I

    .line 2
    .line 3
    return-object p0
.end method

.method public downloadFlags(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 1
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mDownloadFlags:I

    .line 2
    .line 3
    return-object p0
.end method

.method public filename(Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mFilename:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public saveAs(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mSaveAs:Z

    .line 2
    .line 3
    return-object p0
.end method
