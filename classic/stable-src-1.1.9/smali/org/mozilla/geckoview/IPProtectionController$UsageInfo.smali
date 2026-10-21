.class public Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UsageInfo"
.end annotation


# instance fields
.field public final max:J

.field public final remaining:J

.field public final resetTime:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 33
    iput-wide v0, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->remaining:J

    .line 34
    iput-wide v0, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->max:J

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->resetTime:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-wide/16 v0, 0x0

    .line 5
    .line 6
    const-string v2, "remaining"

    .line 7
    .line 8
    invoke-virtual {p1, v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 9
    .line 10
    .line 11
    move-result-wide v2

    .line 12
    iput-wide v2, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->remaining:J

    .line 13
    .line 14
    const-string v2, "max"

    .line 15
    .line 16
    invoke-virtual {p1, v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->k(JLjava/lang/String;)J

    .line 17
    .line 18
    .line 19
    move-result-wide v0

    .line 20
    iput-wide v0, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->max:J

    .line 21
    .line 22
    const-string v0, "resetTime"

    .line 23
    .line 24
    const/4 v1, 0x0

    .line 25
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;->resetTime:Ljava/lang/String;

    .line 30
    .line 31
    return-void
.end method
