.class public Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BlockingData"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData$LogEvent;
    }
.end annotation


# instance fields
.field public final blocked:Z

.field public final category:I

.field public final count:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1000

    .line 31
    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->category:I

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->blocked:Z

    .line 33
    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->count:I

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    const-string v1, "category"

    .line 6
    .line 7
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    iput v1, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->category:I

    .line 12
    .line 13
    const-string v1, "blocked"

    .line 14
    .line 15
    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    iput-boolean v1, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->blocked:Z

    .line 20
    .line 21
    const-string v1, "count"

    .line 22
    .line 23
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->j(ILjava/lang/String;)I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    iput p1, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->count:I

    .line 28
    .line 29
    return-void
.end method
