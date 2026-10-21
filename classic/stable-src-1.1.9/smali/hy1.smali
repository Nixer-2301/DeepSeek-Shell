.class public final Lhy1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final j:Ljava/lang/Object;

.field public static final k:Ljava/util/concurrent/atomic/AtomicReference;

.field public static volatile l:Lhy1;

.field public static final m:Lwp2;


# instance fields
.field public final a:Liw1;

.field public final b:Landroid/content/Context;

.field public final c:Lwp2;

.field public final d:Lwp2;

.field public final e:Lwp2;

.field public final f:Lwp2;

.field public final g:Lpb2;

.field public final h:Lwp2;

.field public final i:Lv82;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lhy1;->j:Ljava/lang/Object;

    .line 7
    .line 8
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lhy1;->k:Ljava/util/concurrent/atomic/AtomicReference;

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    sput-object v0, Lhy1;->l:Lhy1;

    .line 17
    .line 18
    sget-object v0, Ly62;->m:Ly62;

    .line 19
    .line 20
    invoke-static {v0}, Lfi2;->a(Lwp2;)Lwp2;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    sput-object v0, Lhy1;->m:Lwp2;

    .line 25
    .line 26
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lwp2;Lwp2;Lwp2;Lwp2;Lwp2;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Liw1;

    .line 5
    .line 6
    invoke-direct {v0}, Liw1;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lhy1;->a:Liw1;

    .line 10
    .line 11
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    invoke-static {p2}, Lfi2;->a(Lwp2;)Lwp2;

    .line 34
    .line 35
    .line 36
    move-result-object p2

    .line 37
    invoke-static {p3}, Lfi2;->a(Lwp2;)Lwp2;

    .line 38
    .line 39
    .line 40
    move-result-object p3

    .line 41
    new-instance v0, Lor1;

    .line 42
    .line 43
    const/16 v1, 0x1b

    .line 44
    .line 45
    invoke-direct {v0, p4, v1}, Lor1;-><init>(Ljava/lang/Object;I)V

    .line 46
    .line 47
    .line 48
    invoke-static {v0}, Lfi2;->a(Lwp2;)Lwp2;

    .line 49
    .line 50
    .line 51
    move-result-object p4

    .line 52
    invoke-static {p5}, Lfi2;->a(Lwp2;)Lwp2;

    .line 53
    .line 54
    .line 55
    move-result-object p5

    .line 56
    invoke-static {p6}, Lfi2;->a(Lwp2;)Lwp2;

    .line 57
    .line 58
    .line 59
    move-result-object p6

    .line 60
    iput-object p1, p0, Lhy1;->b:Landroid/content/Context;

    .line 61
    .line 62
    iput-object p2, p0, Lhy1;->c:Lwp2;

    .line 63
    .line 64
    iput-object p3, p0, Lhy1;->d:Lwp2;

    .line 65
    .line 66
    iput-object p4, p0, Lhy1;->e:Lwp2;

    .line 67
    .line 68
    iput-object p5, p0, Lhy1;->f:Lwp2;

    .line 69
    .line 70
    new-instance p5, Lpb2;

    .line 71
    .line 72
    invoke-direct {p5, p1, p2, p3}, Lpb2;-><init>(Landroid/content/Context;Lwp2;Lwp2;)V

    .line 73
    .line 74
    .line 75
    iput-object p5, p0, Lhy1;->g:Lpb2;

    .line 76
    .line 77
    iput-object p6, p0, Lhy1;->h:Lwp2;

    .line 78
    .line 79
    new-instance p5, Lv82;

    .line 80
    .line 81
    invoke-direct {p5, p1, p2, p4, p3}, Lv82;-><init>(Landroid/content/Context;Lwp2;Lwp2;Lwp2;)V

    .line 82
    .line 83
    .line 84
    iput-object p5, p0, Lhy1;->i:Lv82;

    .line 85
    .line 86
    return-void
.end method


# virtual methods
.method public final a()Lk23;
    .locals 0

    .line 1
    iget-object p0, p0, Lhy1;->c:Lwp2;

    .line 2
    .line 3
    invoke-interface {p0}, Lwp2;->g()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lk23;

    .line 8
    .line 9
    return-object p0
.end method
