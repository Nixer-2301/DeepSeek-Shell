.class public final Lfz1;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ltr2;
.implements Lmi0;
.implements Lji0;
.implements Lhi0;


# instance fields
.field public final synthetic c:I

.field public final j:Lwz2;

.field public final k:Lzj;


# direct methods
.method public synthetic constructor <init>(Lzj;Lwz2;I)V
    .locals 0

    .line 1
    iput p3, p0, Lfz1;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lfz1;->k:Lzj;

    .line 4
    .line 5
    iput-object p2, p0, Lfz1;->j:Lwz2;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(Lwz2;)V
    .locals 2

    .line 1
    iget v0, p0, Lfz1;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance v0, Ll2;

    .line 7
    .line 8
    const/16 v1, 0xf

    .line 9
    .line 10
    invoke-direct {v0, v1, p0, p1}, Ll2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ll2;->run()V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :pswitch_0
    iget-boolean v0, p1, Lwz2;->d:Z

    .line 18
    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    iget-object p0, p0, Lfz1;->j:Lwz2;

    .line 22
    .line 23
    invoke-virtual {p0}, Lwz2;->k()V

    .line 24
    .line 25
    .line 26
    goto :goto_2

    .line 27
    :cond_0
    :try_start_0
    iget-object v0, p0, Lfz1;->k:Lzj;

    .line 28
    .line 29
    check-cast v0, Loy2;

    .line 30
    .line 31
    invoke-interface {v0, p1}, Lzj;->e(Lwz2;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p1
    :try_end_0
    .catch Laq0; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    iget-object p0, p0, Lfz1;->j:Lwz2;

    .line 36
    .line 37
    invoke-virtual {p0, p1}, Lwz2;->h(Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    goto :goto_2

    .line 41
    :catch_0
    move-exception p1

    .line 42
    goto :goto_0

    .line 43
    :catch_1
    move-exception p1

    .line 44
    goto :goto_1

    .line 45
    :goto_0
    iget-object p0, p0, Lfz1;->j:Lwz2;

    .line 46
    .line 47
    invoke-virtual {p0, p1}, Lwz2;->j(Ljava/lang/Exception;)V

    .line 48
    .line 49
    .line 50
    goto :goto_2

    .line 51
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    instance-of v0, v0, Ljava/lang/Exception;

    .line 56
    .line 57
    if-eqz v0, :cond_1

    .line 58
    .line 59
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    check-cast p1, Ljava/lang/Exception;

    .line 64
    .line 65
    iget-object p0, p0, Lfz1;->j:Lwz2;

    .line 66
    .line 67
    invoke-virtual {p0, p1}, Lwz2;->j(Ljava/lang/Exception;)V

    .line 68
    .line 69
    .line 70
    goto :goto_2

    .line 71
    :cond_1
    iget-object p0, p0, Lfz1;->j:Lwz2;

    .line 72
    .line 73
    invoke-virtual {p0, p1}, Lwz2;->j(Ljava/lang/Exception;)V

    .line 74
    .line 75
    .line 76
    :goto_2
    return-void

    .line 77
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public f()V
    .locals 0

    .line 1
    iget-object p0, p0, Lfz1;->j:Lwz2;

    .line 2
    .line 3
    invoke-virtual {p0}, Lwz2;->k()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public k(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lfz1;->j:Lwz2;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lwz2;->j(Ljava/lang/Exception;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public m(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lfz1;->j:Lwz2;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lwz2;->h(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
