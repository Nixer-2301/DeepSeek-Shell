.class public abstract Lgy0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Lpb0;

.field public final b:Lpb0;


# direct methods
.method public constructor <init>(Lpb0;Lpb0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    if-eqz p2, :cond_0

    .line 7
    .line 8
    iput-object p1, p0, Lgy0;->a:Lpb0;

    .line 9
    .line 10
    iput-object p2, p0, Lgy0;->b:Lpb0;

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    new-instance p0, Lj61;

    .line 14
    .line 15
    const-string p1, "Token requires marks."

    .line 16
    .line 17
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    throw p0
.end method


# virtual methods
.method public abstract a()I
.end method
