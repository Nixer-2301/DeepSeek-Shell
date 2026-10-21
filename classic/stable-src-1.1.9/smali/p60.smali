.class public final Lp60;
.super Lo;

# interfaces
.implements Lg;


# instance fields
.field public c:Lv50;

.field public j:Lwn0;


# virtual methods
.method public final b()Lv;
    .locals 3

    .line 1
    iget-object v0, p0, Lp60;->c:Lv50;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lv50;->b()Lv;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    new-instance v0, Lyb;

    .line 11
    .line 12
    iget-object p0, p0, Lp60;->j:Lwn0;

    .line 13
    .line 14
    const/4 v1, 0x1

    .line 15
    const/4 v2, 0x0

    .line 16
    invoke-direct {v0, v2, v2, p0, v1}, Lyb;-><init>(ZILh;I)V

    .line 17
    .line 18
    .line 19
    return-object v0
.end method
