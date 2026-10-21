.class public Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ScrollPositionUpdate"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate$SourceType;
    }
.end annotation


# static fields
.field public static final SOURCE_OTHER:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SOURCE_USER_INTERACTION:I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# instance fields
.field public final scrollX:F

.field public final scrollY:F

.field public final source:I

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;

.field public final zoom:F


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;FFFI)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput p2, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollX:F

    .line 7
    .line 8
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollY:F

    .line 9
    .line 10
    iput p4, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->zoom:F

    .line 11
    .line 12
    iput p5, p0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->source:I

    .line 13
    .line 14
    return-void
.end method
