.class public abstract Lng;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lq80;


# instance fields
.field public final a:J

.field public final b:Lam;

.field public final c:I

.field public final d:Llw;

.field public final e:I

.field public final f:Ljava/lang/Object;

.field public final g:J

.field public final h:J

.field public final i:Liu0;


# direct methods
.method public constructor <init>(Lxl;Lam;ILlw;ILjava/lang/Object;JJLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance p11, Liu0;

    .line 5
    .line 6
    invoke-direct {p11, p1}, Liu0;-><init>(Lxl;)V

    .line 7
    .line 8
    .line 9
    iput-object p11, p0, Lng;->i:Liu0;

    .line 10
    .line 11
    iput-object p2, p0, Lng;->b:Lam;

    .line 12
    .line 13
    iput p3, p0, Lng;->c:I

    .line 14
    .line 15
    iput-object p4, p0, Lng;->d:Llw;

    .line 16
    .line 17
    iput p5, p0, Lng;->e:I

    .line 18
    .line 19
    iput-object p6, p0, Lng;->f:Ljava/lang/Object;

    .line 20
    .line 21
    iput-wide p7, p0, Lng;->g:J

    .line 22
    .line 23
    iput-wide p9, p0, Lng;->h:J

    .line 24
    .line 25
    sget-object p1, Ln80;->c:Ljava/util/concurrent/atomic/AtomicLong;

    .line 26
    .line 27
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    .line 28
    .line 29
    .line 30
    move-result-wide p1

    .line 31
    iput-wide p1, p0, Lng;->a:J

    .line 32
    .line 33
    return-void
.end method
