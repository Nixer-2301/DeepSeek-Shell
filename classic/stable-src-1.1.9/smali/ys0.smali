.class public final Lys0;
.super Lzx0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final m:Ljava/lang/Object;


# instance fields
.field public final b:J

.field public final c:J

.field public final d:J

.field public final e:J

.field public final f:J

.field public final g:J

.field public final h:Z

.field public final i:Z

.field public final j:Ly62;

.field public final k:Lzc0;

.field public final l:Lvc0;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lys0;->m:Ljava/lang/Object;

    .line 7
    .line 8
    new-instance v0, Loy2;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    sget-object v1, Lv40;->j:Ls40;

    .line 14
    .line 15
    sget-object v1, Lzn0;->m:Lzn0;

    .line 16
    .line 17
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 18
    .line 19
    new-instance v2, Luc0;

    .line 20
    .line 21
    invoke-direct {v2}, Luc0;-><init>()V

    .line 22
    .line 23
    .line 24
    sget-object v3, Lxc0;->a:Lxc0;

    .line 25
    .line 26
    sget-object v3, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    .line 27
    .line 28
    if-eqz v3, :cond_0

    .line 29
    .line 30
    new-instance v4, Lwc0;

    .line 31
    .line 32
    invoke-direct {v4, v3, v1}, Lwc0;-><init>(Landroid/net/Uri;Lv40;)V

    .line 33
    .line 34
    .line 35
    :cond_0
    new-instance v1, Lzc0;

    .line 36
    .line 37
    invoke-virtual {v0}, Loy2;->h()Ltc0;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v2}, Luc0;->a()Lvc0;

    .line 41
    .line 42
    .line 43
    sget-object v0, Led0;->A:Led0;

    .line 44
    .line 45
    return-void
.end method

.method public constructor <init>(JJJJJJZZLy62;Lzc0;Lvc0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lys0;->b:J

    .line 5
    .line 6
    iput-wide p3, p0, Lys0;->c:J

    .line 7
    .line 8
    iput-wide p5, p0, Lys0;->d:J

    .line 9
    .line 10
    iput-wide p7, p0, Lys0;->e:J

    .line 11
    .line 12
    iput-wide p9, p0, Lys0;->f:J

    .line 13
    .line 14
    iput-wide p11, p0, Lys0;->g:J

    .line 15
    .line 16
    iput-boolean p13, p0, Lys0;->h:Z

    .line 17
    .line 18
    iput-boolean p14, p0, Lys0;->i:Z

    .line 19
    .line 20
    iput-object p15, p0, Lys0;->j:Ly62;

    .line 21
    .line 22
    invoke-virtual/range {p16 .. p16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    move-object/from16 p1, p16

    .line 26
    .line 27
    iput-object p1, p0, Lys0;->k:Lzc0;

    .line 28
    .line 29
    move-object/from16 p1, p17

    .line 30
    .line 31
    iput-object p1, p0, Lys0;->l:Lvc0;

    .line 32
    .line 33
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)I
    .locals 0

    .line 1
    sget-object p0, Lys0;->m:Ljava/lang/Object;

    .line 2
    .line 3
    if-eq p0, p1, :cond_0

    .line 4
    .line 5
    const/4 p0, -0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public final f(ILxx0;Z)Lxx0;
    .locals 5

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-static {p1, v0}, Lza2;->j(II)V

    .line 3
    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    if-eqz p3, :cond_0

    .line 7
    .line 8
    sget-object p3, Lys0;->m:Ljava/lang/Object;

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    move-object p3, p1

    .line 12
    :goto_0
    iget-wide v0, p0, Lys0;->f:J

    .line 13
    .line 14
    neg-long v0, v0

    .line 15
    sget-object v2, Lc3;->c:Lc3;

    .line 16
    .line 17
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    iput-object p1, p2, Lxx0;->a:Ljava/lang/Object;

    .line 21
    .line 22
    iput-object p3, p2, Lxx0;->b:Ljava/lang/Object;

    .line 23
    .line 24
    const/4 p1, 0x0

    .line 25
    iput p1, p2, Lxx0;->c:I

    .line 26
    .line 27
    iget-wide v3, p0, Lys0;->d:J

    .line 28
    .line 29
    iput-wide v3, p2, Lxx0;->d:J

    .line 30
    .line 31
    iput-wide v0, p2, Lxx0;->e:J

    .line 32
    .line 33
    iput-object v2, p2, Lxx0;->g:Lc3;

    .line 34
    .line 35
    iput-boolean p1, p2, Lxx0;->f:Z

    .line 36
    .line 37
    return-object p2
.end method

.method public final h()I
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public final l(I)Ljava/lang/Object;
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    invoke-static {p1, p0}, Lza2;->j(II)V

    .line 3
    .line 4
    .line 5
    sget-object p0, Lys0;->m:Ljava/lang/Object;

    .line 6
    .line 7
    return-object p0
.end method

.method public final m(ILyx0;J)Lyx0;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    move/from16 v2, p1

    .line 5
    .line 6
    invoke-static {v2, v1}, Lza2;->j(II)V

    .line 7
    .line 8
    .line 9
    iget-wide v1, v0, Lys0;->g:J

    .line 10
    .line 11
    iget-boolean v11, v0, Lys0;->h:Z

    .line 12
    .line 13
    if-eqz v11, :cond_1

    .line 14
    .line 15
    iget-boolean v3, v0, Lys0;->i:Z

    .line 16
    .line 17
    if-nez v3, :cond_1

    .line 18
    .line 19
    const-wide/16 v3, 0x0

    .line 20
    .line 21
    cmp-long v3, p3, v3

    .line 22
    .line 23
    if-eqz v3, :cond_1

    .line 24
    .line 25
    iget-wide v3, v0, Lys0;->e:J

    .line 26
    .line 27
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    cmp-long v7, v3, v5

    .line 33
    .line 34
    if-nez v7, :cond_0

    .line 35
    .line 36
    :goto_0
    move-wide v13, v5

    .line 37
    goto :goto_1

    .line 38
    :cond_0
    add-long v1, v1, p3

    .line 39
    .line 40
    cmp-long v3, v1, v3

    .line 41
    .line 42
    if-lez v3, :cond_1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    move-wide v13, v1

    .line 46
    :goto_1
    sget-object v1, Lyx0;->p:Ljava/lang/Object;

    .line 47
    .line 48
    iget-wide v1, v0, Lys0;->e:J

    .line 49
    .line 50
    iget-wide v3, v0, Lys0;->f:J

    .line 51
    .line 52
    move-wide/from16 v17, v3

    .line 53
    .line 54
    iget-object v4, v0, Lys0;->k:Lzc0;

    .line 55
    .line 56
    iget-object v5, v0, Lys0;->j:Ly62;

    .line 57
    .line 58
    iget-wide v6, v0, Lys0;->b:J

    .line 59
    .line 60
    iget-wide v8, v0, Lys0;->c:J

    .line 61
    .line 62
    const/4 v10, 0x1

    .line 63
    iget-object v12, v0, Lys0;->l:Lvc0;

    .line 64
    .line 65
    move-object/from16 v3, p2

    .line 66
    .line 67
    move-wide v15, v1

    .line 68
    invoke-virtual/range {v3 .. v18}, Lyx0;->b(Lzc0;Ly62;JJZZLvc0;JJJ)V

    .line 69
    .line 70
    .line 71
    return-object p2
.end method

.method public final o()I
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method
