.class public final Llk0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final q:Lvo;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljk0;

.field public final c:Landroid/util/SparseArray;

.field public final d:Z

.field public final e:Lyo;

.field public final f:Lrw0;

.field public final g:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public final h:J

.field public final i:Lt11;

.field public j:Lb6;

.field public k:Ltw0;

.field public l:Landroid/util/Pair;

.field public m:I

.field public n:I

.field public o:J

.field public p:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lvo;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lvo;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Llk0;->q:Lvo;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Lgk0;)V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lgk0;->a:Landroid/content/Context;

    .line 5
    .line 6
    iput-object v0, p0, Llk0;->a:Landroid/content/Context;

    .line 7
    .line 8
    new-instance v0, Lb6;

    .line 9
    .line 10
    invoke-direct {v0}, Lb6;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Llk0;->j:Lb6;

    .line 14
    .line 15
    iget-object v0, p1, Lgk0;->c:Ljk0;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Llk0;->b:Ljk0;

    .line 21
    .line 22
    new-instance v0, Landroid/util/SparseArray;

    .line 23
    .line 24
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Llk0;->c:Landroid/util/SparseArray;

    .line 28
    .line 29
    sget-object v0, Lv40;->j:Ls40;

    .line 30
    .line 31
    sget-object v0, Lzn0;->m:Lzn0;

    .line 32
    .line 33
    iget-boolean v0, p1, Lgk0;->d:Z

    .line 34
    .line 35
    iput-boolean v0, p0, Llk0;->d:Z

    .line 36
    .line 37
    iget-object v0, p1, Lgk0;->e:Lrw0;

    .line 38
    .line 39
    iput-object v0, p0, Llk0;->f:Lrw0;

    .line 40
    .line 41
    iget-wide v1, p1, Lgk0;->g:J

    .line 42
    .line 43
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    cmp-long v5, v1, v3

    .line 49
    .line 50
    if-eqz v5, :cond_0

    .line 51
    .line 52
    neg-long v1, v1

    .line 53
    goto :goto_0

    .line 54
    :cond_0
    move-wide v1, v3

    .line 55
    :goto_0
    iput-wide v1, p0, Llk0;->h:J

    .line 56
    .line 57
    iget-object v1, p1, Lgk0;->h:Lt11;

    .line 58
    .line 59
    iput-object v1, p0, Llk0;->i:Lt11;

    .line 60
    .line 61
    new-instance v2, Lyo;

    .line 62
    .line 63
    iget-object p1, p1, Lgk0;->b:Ls11;

    .line 64
    .line 65
    invoke-direct {v2, p1, v1, v0}, Lyo;-><init>(Ls11;Lt11;Lrw0;)V

    .line 66
    .line 67
    .line 68
    iput-object v2, p0, Llk0;->e:Lyo;

    .line 69
    .line 70
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 71
    .line 72
    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    .line 73
    .line 74
    .line 75
    iput-object p1, p0, Llk0;->g:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 76
    .line 77
    new-instance p1, Lkw;

    .line 78
    .line 79
    invoke-direct {p1}, Lkw;-><init>()V

    .line 80
    .line 81
    .line 82
    new-instance v0, Llw;

    .line 83
    .line 84
    invoke-direct {v0, p1}, Llw;-><init>(Lkw;)V

    .line 85
    .line 86
    .line 87
    iput-wide v3, p0, Llk0;->o:J

    .line 88
    .line 89
    const/4 p1, -0x1

    .line 90
    iput p1, p0, Llk0;->p:I

    .line 91
    .line 92
    const/4 p1, 0x0

    .line 93
    iput p1, p0, Llk0;->n:I

    .line 94
    .line 95
    return-void
.end method
