.class public final Lov0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lbz0;


# instance fields
.field public final a:Lbz0;

.field public final b:Lmv0;

.field public final c:Lij0;

.field public d:I

.field public e:I

.field public f:[B

.field public g:Lnv0;

.field public h:Llw;

.field public i:Z


# direct methods
.method public constructor <init>(Lbz0;Lmv0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lov0;->a:Lbz0;

    .line 5
    .line 6
    iput-object p2, p0, Lov0;->b:Lmv0;

    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput p1, p0, Lov0;->d:I

    .line 10
    .line 11
    iput p1, p0, Lov0;->e:I

    .line 12
    .line 13
    sget-object p1, Lb11;->b:[B

    .line 14
    .line 15
    iput-object p1, p0, Lov0;->f:[B

    .line 16
    .line 17
    new-instance p1, Lij0;

    .line 18
    .line 19
    invoke-direct {p1}, Lij0;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Lov0;->c:Lij0;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final a(JIIILaz0;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lov0;->g:Lnv0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lov0;->a:Lbz0;

    .line 6
    .line 7
    invoke-interface/range {p0 .. p6}, Lbz0;->a(JIIILaz0;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const/4 v1, 0x0

    .line 12
    if-nez p6, :cond_1

    .line 13
    .line 14
    const/4 p6, 0x1

    .line 15
    goto :goto_0

    .line 16
    :cond_1
    move p6, v1

    .line 17
    :goto_0
    const-string v0, "DRM on subtitles is not supported"

    .line 18
    .line 19
    invoke-static {v0, p6}, Lza2;->e(Ljava/lang/String;Z)V

    .line 20
    .line 21
    .line 22
    iget p6, p0, Lov0;->e:I

    .line 23
    .line 24
    sub-int/2addr p6, p5

    .line 25
    sub-int/2addr p6, p4

    .line 26
    :try_start_0
    iget-object p5, p0, Lov0;->g:Lnv0;

    .line 27
    .line 28
    iget-object v0, p0, Lov0;->f:[B

    .line 29
    .line 30
    new-instance v2, Lpm;

    .line 31
    .line 32
    invoke-direct {v2, p0, p1, p2, p3}, Lpm;-><init>(Lov0;JI)V

    .line 33
    .line 34
    .line 35
    invoke-interface {p5, v0, p6, p4, v2}, Lnv0;->t([BIILkj;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    .line 37
    .line 38
    goto :goto_1

    .line 39
    :catch_0
    move-exception v0

    .line 40
    move-object p1, v0

    .line 41
    iget-boolean p2, p0, Lov0;->i:Z

    .line 42
    .line 43
    if-eqz p2, :cond_3

    .line 44
    .line 45
    const-string p2, "SubtitleTranscodingTO"

    .line 46
    .line 47
    const-string p3, "Parsing subtitles failed, ignoring sample."

    .line 48
    .line 49
    invoke-static {p2, p3, p1}, Lou1;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 50
    .line 51
    .line 52
    :goto_1
    add-int/2addr p6, p4

    .line 53
    iput p6, p0, Lov0;->d:I

    .line 54
    .line 55
    iget p1, p0, Lov0;->e:I

    .line 56
    .line 57
    if-ne p6, p1, :cond_2

    .line 58
    .line 59
    iput v1, p0, Lov0;->d:I

    .line 60
    .line 61
    iput v1, p0, Lov0;->e:I

    .line 62
    .line 63
    :cond_2
    return-void

    .line 64
    :cond_3
    throw p1
.end method

.method public final b(Lij0;II)V
    .locals 1

    .line 1
    iget-object v0, p0, Lov0;->g:Lnv0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lov0;->a:Lbz0;

    .line 6
    .line 7
    invoke-interface {p0, p1, p2, p3}, Lbz0;->b(Lij0;II)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    invoke-virtual {p0, p2}, Lov0;->e(I)V

    .line 12
    .line 13
    .line 14
    iget-object p3, p0, Lov0;->f:[B

    .line 15
    .line 16
    iget v0, p0, Lov0;->e:I

    .line 17
    .line 18
    invoke-virtual {p1, p3, v0, p2}, Lij0;->j([BII)V

    .line 19
    .line 20
    .line 21
    iget p1, p0, Lov0;->e:I

    .line 22
    .line 23
    add-int/2addr p1, p2

    .line 24
    iput p1, p0, Lov0;->e:I

    .line 25
    .line 26
    return-void
.end method

.method public final c(Lin;IZ)I
    .locals 2

    .line 1
    iget-object v0, p0, Lov0;->g:Lnv0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object p0, p0, Lov0;->a:Lbz0;

    .line 6
    .line 7
    invoke-interface {p0, p1, p2, p3}, Lbz0;->c(Lin;IZ)I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0

    .line 12
    :cond_0
    invoke-virtual {p0, p2}, Lov0;->e(I)V

    .line 13
    .line 14
    .line 15
    iget-object v0, p0, Lov0;->f:[B

    .line 16
    .line 17
    iget v1, p0, Lov0;->e:I

    .line 18
    .line 19
    invoke-virtual {p1, v0, v1, p2}, Lin;->read([BII)I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    const/4 p2, -0x1

    .line 24
    if-ne p1, p2, :cond_2

    .line 25
    .line 26
    if-eqz p3, :cond_1

    .line 27
    .line 28
    return p2

    .line 29
    :cond_1
    invoke-static {}, Lw9;->a()V

    .line 30
    .line 31
    .line 32
    const/4 p0, 0x0

    .line 33
    return p0

    .line 34
    :cond_2
    iget p2, p0, Lov0;->e:I

    .line 35
    .line 36
    add-int/2addr p2, p1

    .line 37
    iput p2, p0, Lov0;->e:I

    .line 38
    .line 39
    return p1
.end method

.method public final d(Llw;)V
    .locals 5

    .line 1
    iget-object v0, p1, Llw;->o:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p1, Llw;->o:Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v0}, Lnf0;->g(Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v2, 0x3

    .line 13
    if-ne v1, v2, :cond_0

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v1, 0x0

    .line 18
    :goto_0
    invoke-static {v1}, Lza2;->f(Z)V

    .line 19
    .line 20
    .line 21
    iget-object v1, p0, Lov0;->h:Llw;

    .line 22
    .line 23
    invoke-virtual {p1, v1}, Llw;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    iget-object v2, p0, Lov0;->b:Lmv0;

    .line 28
    .line 29
    if-nez v1, :cond_2

    .line 30
    .line 31
    iput-object p1, p0, Lov0;->h:Llw;

    .line 32
    .line 33
    invoke-interface {v2, p1}, Lmv0;->d(Llw;)Z

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    if-eqz v1, :cond_1

    .line 38
    .line 39
    invoke-interface {v2, p1}, Lmv0;->c(Llw;)Lnv0;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    goto :goto_1

    .line 44
    :cond_1
    const/4 v1, 0x0

    .line 45
    :goto_1
    iput-object v1, p0, Lov0;->g:Lnv0;

    .line 46
    .line 47
    :cond_2
    iget-object v1, p0, Lov0;->g:Lnv0;

    .line 48
    .line 49
    iget-object p0, p0, Lov0;->a:Lbz0;

    .line 50
    .line 51
    if-nez v1, :cond_3

    .line 52
    .line 53
    invoke-interface {p0, p1}, Lbz0;->d(Llw;)V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_3
    invoke-virtual {p1}, Llw;->a()Lkw;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    const-string v3, "application/x-media3-cues"

    .line 62
    .line 63
    invoke-static {v3}, Lnf0;->m(Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    iput-object v3, v1, Lkw;->n:Ljava/lang/String;

    .line 68
    .line 69
    iput-object v0, v1, Lkw;->j:Ljava/lang/String;

    .line 70
    .line 71
    const-wide v3, 0x7fffffffffffffffL

    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    iput-wide v3, v1, Lkw;->s:J

    .line 77
    .line 78
    invoke-interface {v2, p1}, Lmv0;->g(Llw;)I

    .line 79
    .line 80
    .line 81
    move-result p1

    .line 82
    iput p1, v1, Lkw;->O:I

    .line 83
    .line 84
    new-instance p1, Llw;

    .line 85
    .line 86
    invoke-direct {p1, v1}, Llw;-><init>(Lkw;)V

    .line 87
    .line 88
    .line 89
    invoke-interface {p0, p1}, Lbz0;->d(Llw;)V

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public final e(I)V
    .locals 4

    .line 1
    iget-object v0, p0, Lov0;->f:[B

    .line 2
    .line 3
    array-length v0, v0

    .line 4
    iget v1, p0, Lov0;->e:I

    .line 5
    .line 6
    sub-int/2addr v0, v1

    .line 7
    if-lt v0, p1, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    iget v0, p0, Lov0;->d:I

    .line 11
    .line 12
    sub-int/2addr v1, v0

    .line 13
    mul-int/lit8 v0, v1, 0x2

    .line 14
    .line 15
    add-int/2addr p1, v1

    .line 16
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    iget-object v0, p0, Lov0;->f:[B

    .line 21
    .line 22
    array-length v2, v0

    .line 23
    if-gt p1, v2, :cond_1

    .line 24
    .line 25
    move-object p1, v0

    .line 26
    goto :goto_0

    .line 27
    :cond_1
    new-array p1, p1, [B

    .line 28
    .line 29
    :goto_0
    iget v2, p0, Lov0;->d:I

    .line 30
    .line 31
    const/4 v3, 0x0

    .line 32
    invoke-static {v0, v2, p1, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 33
    .line 34
    .line 35
    iput v3, p0, Lov0;->d:I

    .line 36
    .line 37
    iput v1, p0, Lov0;->e:I

    .line 38
    .line 39
    iput-object p1, p0, Lov0;->f:[B

    .line 40
    .line 41
    return-void
.end method
