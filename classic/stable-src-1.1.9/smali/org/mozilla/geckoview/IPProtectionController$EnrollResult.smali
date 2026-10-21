.class public Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EnrollResult"
.end annotation


# instance fields
.field public final error:Ljava/lang/String;

.field public final isEnrolledAndEntitled:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;->isEnrolledAndEntitled:Z

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;->error:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "isEnrolledAndEntitled"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->d(Ljava/lang/String;Z)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iput-boolean v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;->isEnrolledAndEntitled:Z

    .line 12
    .line 13
    const-string v0, "error"

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$EnrollResult;->error:Ljava/lang/String;

    .line 21
    .line 22
    return-void
.end method
