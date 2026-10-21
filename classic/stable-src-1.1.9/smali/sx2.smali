.class public final Lsx2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lqx2;I)V
    .locals 1

    .line 1
    iput p3, p0, Lsx2;->a:I

    .line 2
    .line 3
    packed-switch p3, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance p3, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p3, p0, Lsx2;->b:Ljava/lang/Object;

    .line 15
    .line 16
    new-instance p0, Lsx2;

    .line 17
    .line 18
    const/4 v0, 0x1

    .line 19
    invoke-direct {p0, p1, p2, v0}, Lsx2;-><init>(Landroid/content/Context;Lqx2;I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p3, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    .line 28
    .line 29
    sget-object p2, Lde;->e:Lde;

    .line 30
    .line 31
    invoke-static {p1}, Loz0;->b(Landroid/content/Context;)V

    .line 32
    .line 33
    .line 34
    invoke-static {}, Loz0;->a()Loz0;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {p1, p2}, Loz0;->c(Lde;)Lv6;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    sget-object p2, Lde;->d:Ljava/util/Set;

    .line 43
    .line 44
    new-instance p3, Lws;

    .line 45
    .line 46
    const-string v0, "json"

    .line 47
    .line 48
    invoke-direct {p3, v0}, Lws;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-interface {p2, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result p2

    .line 55
    if-eqz p2, :cond_0

    .line 56
    .line 57
    new-instance p2, Lx60;

    .line 58
    .line 59
    new-instance p3, Lzl2;

    .line 60
    .line 61
    const/4 v0, 0x2

    .line 62
    invoke-direct {p3, p1, v0}, Lzl2;-><init>(Ljava/lang/Object;I)V

    .line 63
    .line 64
    .line 65
    invoke-direct {p2, p3}, Lx60;-><init>(Lcm0;)V

    .line 66
    .line 67
    .line 68
    :cond_0
    new-instance p2, Lx60;

    .line 69
    .line 70
    new-instance p3, Lzl2;

    .line 71
    .line 72
    const/4 v0, 0x3

    .line 73
    invoke-direct {p3, p1, v0}, Lzl2;-><init>(Ljava/lang/Object;I)V

    .line 74
    .line 75
    .line 76
    invoke-direct {p2, p3}, Lx60;-><init>(Lcm0;)V

    .line 77
    .line 78
    .line 79
    iput-object p2, p0, Lsx2;->b:Ljava/lang/Object;

    .line 80
    .line 81
    return-void

    .line 82
    nop

    .line 83
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final a(La0;)V
    .locals 3

    .line 1
    iget v0, p0, Lsx2;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Lsx2;->b:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lx60;

    .line 9
    .line 10
    invoke-virtual {p0}, Lx60;->get()Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lnz0;

    .line 15
    .line 16
    iget v0, p1, La0;->c:I

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    invoke-virtual {p1}, La0;->q()[B

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    new-instance v0, Lab;

    .line 25
    .line 26
    sget-object v1, Lfl0;->c:Lfl0;

    .line 27
    .line 28
    invoke-direct {v0, p1, v1}, Lab;-><init>(Ljava/lang/Object;Lfl0;)V

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    invoke-virtual {p1}, La0;->q()[B

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    new-instance v0, Lab;

    .line 37
    .line 38
    sget-object v1, Lfl0;->j:Lfl0;

    .line 39
    .line 40
    invoke-direct {v0, p1, v1}, Lab;-><init>(Ljava/lang/Object;Lfl0;)V

    .line 41
    .line 42
    .line 43
    :goto_0
    invoke-virtual {p0, v0}, Lnz0;->a(Lab;)V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :pswitch_0
    check-cast p0, Ljava/util/ArrayList;

    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    const/4 v1, 0x0

    .line 54
    :goto_1
    if-ge v1, v0, :cond_1

    .line 55
    .line 56
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    add-int/lit8 v1, v1, 0x1

    .line 61
    .line 62
    check-cast v2, Lsx2;

    .line 63
    .line 64
    invoke-virtual {v2, p1}, Lsx2;->a(La0;)V

    .line 65
    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_1
    return-void

    .line 69
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
