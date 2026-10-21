.class public Lorg/mozilla/geckoview/WebExtension$DownloadInitData;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadInitData"
.end annotation


# instance fields
.field public final download:Lorg/mozilla/geckoview/WebExtension$Download;

.field public final initData:Lorg/mozilla/geckoview/WebExtension$Download$Info;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension$Download;Lorg/mozilla/geckoview/WebExtension$Download$Info;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->download:Lorg/mozilla/geckoview/WebExtension$Download;

    .line 5
    .line 6
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->initData:Lorg/mozilla/geckoview/WebExtension$Download$Info;

    .line 7
    .line 8
    return-void
.end method
