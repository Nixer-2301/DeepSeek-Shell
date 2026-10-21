.class public final Lgk0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ls11;

.field public c:Ljk0;

.field public d:Z

.field public e:Lrw0;

.field public f:Z

.field public g:J

.field public final h:Lt11;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ls11;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    iput-object p1, p0, Lgk0;->a:Landroid/content/Context;

    .line 9
    .line 10
    iput-object p2, p0, Lgk0;->b:Ls11;

    .line 11
    .line 12
    const-wide/16 p1, 0x3a98

    .line 13
    .line 14
    iput-wide p1, p0, Lgk0;->g:J

    .line 15
    .line 16
    new-instance p1, Lt11;

    .line 17
    .line 18
    invoke-direct {p1}, Lt11;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Lgk0;->h:Lt11;

    .line 22
    .line 23
    sget-object p1, Lrw0;->a:Lrw0;

    .line 24
    .line 25
    iput-object p1, p0, Lgk0;->e:Lrw0;

    .line 26
    .line 27
    return-void
.end method
