.class public Lorg/mozilla/geckoview/WebExtension$BlocklistStateFlags;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BlocklistStateFlags"
.end annotation


# static fields
.field public static final BLOCKED:I = 0x2

.field public static final NOT_BLOCKED:I = 0x0

.field public static final OUTDATED:I = 0x3

.field public static final SOFTBLOCKED:I = 0x1

.field public static final VULNERABLE_NO_UPDATE:I = 0x5

.field public static final VULNERABLE_UPDATE_AVAILABLE:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method
