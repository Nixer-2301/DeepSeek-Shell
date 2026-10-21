.class public final synthetic Lpz;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lei0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lpz;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lpz;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Ly51;)Ly51;
    .locals 5

    .line 1
    iget v0, p0, Lpz;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Lpz;->b:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lqw0;

    .line 9
    .line 10
    iget-object p1, p0, Lqw0;->b:Ljava/util/ArrayList;

    .line 11
    .line 12
    iget-object v0, p2, Ly51;->a:Lv51;

    .line 13
    .line 14
    const/16 v1, 0x207

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lv51;->h(I)Ll50;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget-object v2, p2, Ly51;->a:Lv51;

    .line 21
    .line 22
    const/16 v3, 0x40

    .line 23
    .line 24
    invoke-virtual {v2, v3}, Lv51;->h(I)Ll50;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    invoke-static {v0, v4}, Ll50;->b(Ll50;Ll50;)Ll50;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v2, v1}, Lv51;->i(I)Ll50;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v2, v3}, Lv51;->i(I)Ll50;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    invoke-static {v1, v2}, Ll50;->b(Ll50;Ll50;)Ll50;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    iget-object v2, p0, Lqw0;->c:Ll50;

    .line 45
    .line 46
    invoke-virtual {v0, v2}, Ll50;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    if-eqz v2, :cond_0

    .line 51
    .line 52
    iget-object v2, p0, Lqw0;->d:Ll50;

    .line 53
    .line 54
    invoke-virtual {v1, v2}, Ll50;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    if-nez v2, :cond_2

    .line 59
    .line 60
    :cond_0
    iput-object v0, p0, Lqw0;->c:Ll50;

    .line 61
    .line 62
    iput-object v1, p0, Lqw0;->d:Ll50;

    .line 63
    .line 64
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 65
    .line 66
    .line 67
    move-result p0

    .line 68
    add-int/lit8 p0, p0, -0x1

    .line 69
    .line 70
    :goto_0
    if-ltz p0, :cond_2

    .line 71
    .line 72
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    check-cast v0, Lam0;

    .line 77
    .line 78
    iget-object v0, v0, Lam0;->a:Ljava/util/ArrayList;

    .line 79
    .line 80
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    add-int/lit8 v1, v1, -0x1

    .line 85
    .line 86
    if-gez v1, :cond_1

    .line 87
    .line 88
    add-int/lit8 p0, p0, -0x1

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_1
    invoke-static {v1, v0}, Lqt0;->g(ILjava/util/ArrayList;)Ljava/lang/ClassCastException;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    throw p0

    .line 96
    :cond_2
    return-object p2

    .line 97
    :pswitch_0
    check-cast p0, Lorg/mozilla/geckoview/GeckoView;

    .line 98
    .line 99
    invoke-static {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView;->a(Lorg/mozilla/geckoview/GeckoView;Landroid/view/View;Ly51;)Ly51;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    return-object p0

    .line 104
    nop

    .line 105
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
