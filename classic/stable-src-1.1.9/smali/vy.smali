.class public final Lvy;
.super Ljava/lang/RuntimeException;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:I


# direct methods
.method public constructor <init>(II)V
    .locals 2

    .line 1
    const-string v0, "Could not start process, errorCode: "

    .line 2
    .line 3
    const-string v1, " PID: "

    .line 4
    .line 5
    invoke-static {v0, p1, p2, v1}, Lj01;->l(Ljava/lang/String;IILjava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p2

    .line 9
    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iput p1, p0, Lvy;->c:I

    .line 13
    .line 14
    return-void
.end method
