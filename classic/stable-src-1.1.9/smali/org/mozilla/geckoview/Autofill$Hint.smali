.class public final Lorg/mozilla/geckoview/Autofill$Hint;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Hint"
.end annotation


# static fields
.field public static final EMAIL_ADDRESS:I = 0x0

.field public static final NONE:I = -0x1

.field public static final PASSWORD:I = 0x1

.field public static final URI:I = 0x2

.field public static final USERNAME:I = 0x3


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 5

    .line 1
    add-int/lit8 p0, p0, 0x1

    .line 2
    .line 3
    const-string v0, "URI"

    .line 4
    .line 5
    const-string v1, "USERNAME"

    .line 6
    .line 7
    const-string v2, "NONE"

    .line 8
    .line 9
    const-string v3, "EMAIL"

    .line 10
    .line 11
    const-string v4, "PASSWORD"

    .line 12
    .line 13
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-ltz p0, :cond_1

    .line 18
    .line 19
    const/4 v1, 0x5

    .line 20
    if-lt p0, v1, :cond_0

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    aget-object p0, v0, p0

    .line 24
    .line 25
    return-object p0

    .line 26
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 27
    return-object p0
.end method
