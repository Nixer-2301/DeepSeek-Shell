.class public Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;
.super Ljava/lang/Exception;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PageExtractionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PageExtractionException"
.end annotation


# static fields
.field public static final ERROR_MALFORMED_RESULT:Ljava/lang/String; = "MALFORMED_RESULT"

.field public static final ERROR_NULL_RESULT:Ljava/lang/String; = "NULL_RESULT"

.field public static final ERROR_UNKNOWN:Ljava/lang/String; = "UNKNOWN_ERROR"


# instance fields
.field public final errorType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 1
    const-string v0, "Unable to extract page content: "

    .line 2
    .line 3
    invoke-static {v0, p1}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;->errorType:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 13
    const-string v0, "Unable to extract page content: "

    .line 14
    invoke-static {v0, p1}, Lqt0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 15
    invoke-direct {p0, v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 16
    iput-object p1, p0, Lorg/mozilla/geckoview/PageExtractionController$PageExtractionException;->errorType:Ljava/lang/String;

    return-void
.end method
