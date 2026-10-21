.class public Lorg/mozilla/geckoview/ScreenLength;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ScreenLength$ScreenLengthType;
    }
.end annotation


# static fields
.field public static final DOCUMENT_HEIGHT:I = 0x4

.field public static final DOCUMENT_WIDTH:I = 0x3

.field public static final PIXEL:I = 0x0

.field public static final VISUAL_VIEWPORT_HEIGHT:I = 0x2

.field public static final VISUAL_VIEWPORT_WIDTH:I = 0x1


# instance fields
.field private final mType:I

.field private final mValue:D


# direct methods
.method public constructor <init>(DI)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lorg/mozilla/geckoview/ScreenLength;->mValue:D

    .line 5
    .line 6
    iput p3, p0, Lorg/mozilla/geckoview/ScreenLength;->mType:I

    .line 7
    .line 8
    return-void
.end method

.method public static bottom()Lorg/mozilla/geckoview/ScreenLength;
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/ScreenLength;

    .line 2
    .line 3
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 4
    .line 5
    const/4 v3, 0x4

    .line 6
    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/geckoview/ScreenLength;-><init>(DI)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method

.method public static fromPixels(D)Lorg/mozilla/geckoview/ScreenLength;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/ScreenLength;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, p1, v1}, Lorg/mozilla/geckoview/ScreenLength;-><init>(DI)V

    .line 5
    .line 6
    .line 7
    return-object v0
.end method

.method public static fromVisualViewportHeight(D)Lorg/mozilla/geckoview/ScreenLength;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/ScreenLength;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {v0, p0, p1, v1}, Lorg/mozilla/geckoview/ScreenLength;-><init>(DI)V

    .line 5
    .line 6
    .line 7
    return-object v0
.end method

.method public static fromVisualViewportWidth(D)Lorg/mozilla/geckoview/ScreenLength;
    .locals 2

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/ScreenLength;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p0, p1, v1}, Lorg/mozilla/geckoview/ScreenLength;-><init>(DI)V

    .line 5
    .line 6
    .line 7
    return-object v0
.end method

.method public static top()Lorg/mozilla/geckoview/ScreenLength;
    .locals 1

    .line 1
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
.end method

.method public static zero()Lorg/mozilla/geckoview/ScreenLength;
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/ScreenLength;

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    const/4 v3, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/geckoview/ScreenLength;-><init>(DI)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public getType()I
    .locals 0

    .line 1
    iget p0, p0, Lorg/mozilla/geckoview/ScreenLength;->mType:I

    .line 2
    .line 3
    return p0
.end method

.method public getValue()D
    .locals 2

    .line 1
    iget-wide v0, p0, Lorg/mozilla/geckoview/ScreenLength;->mValue:D

    .line 2
    .line 3
    return-wide v0
.end method
