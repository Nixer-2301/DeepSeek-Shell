.class public final Lp9;
.super Ljava/lang/Exception;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:I

.field public final j:Z

.field public final k:Llw;


# direct methods
.method public constructor <init>(ILlw;Z)V
    .locals 1

    .line 1
    const-string v0, "AudioTrack write failed: "

    .line 2
    .line 3
    invoke-static {p1, v0}, Lyh;->h(ILjava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iput-boolean p3, p0, Lp9;->j:Z

    .line 11
    .line 12
    iput p1, p0, Lp9;->c:I

    .line 13
    .line 14
    iput-object p2, p0, Lp9;->k:Llw;

    .line 15
    .line 16
    return-void
.end method
