.class Lcom/local/deepseekshell/MainActivity$c;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/local/deepseekshell/e0$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/local/deepseekshell/MainActivity;->l4(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:[Lcom/local/deepseekshell/e0;

.field final synthetic d:Lcom/local/deepseekshell/MainActivity;


# direct methods
.method public constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;[Lcom/local/deepseekshell/e0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    iput-wide p2, p0, Lcom/local/deepseekshell/MainActivity$c;->a:J

    .line 4
    .line 5
    iput-object p4, p0, Lcom/local/deepseekshell/MainActivity$c;->b:Ljava/lang/String;

    .line 6
    .line 7
    iput-object p5, p0, Lcom/local/deepseekshell/MainActivity$c;->c:[Lcom/local/deepseekshell/e0;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public a()V
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity$c;->e()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    invoke-static {v0}, Lcom/local/deepseekshell/MainActivity;->p1(Lcom/local/deepseekshell/MainActivity;)J

    .line 10
    .line 11
    .line 12
    move-result-wide v1

    .line 13
    const-wide/16 v3, 0x1

    .line 14
    .line 15
    add-long/2addr v1, v3

    .line 16
    invoke-static {v0, v1, v2}, Lcom/local/deepseekshell/MainActivity;->t1(Lcom/local/deepseekshell/MainActivity;J)V

    .line 17
    .line 18
    .line 19
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 20
    .line 21
    invoke-virtual {v0}, Lcom/local/deepseekshell/MainActivity;->E1()V

    .line 22
    .line 23
    .line 24
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 25
    .line 26
    invoke-static {p0}, Lcom/local/deepseekshell/MainActivity;->n1(Lcom/local/deepseekshell/MainActivity;)Lcom/local/deepseekshell/a0;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-virtual {p0}, Lcom/local/deepseekshell/a0;->g()V

    .line 31
    .line 32
    .line 33
    :cond_0
    return-void
.end method

.method public b(Ljava/lang/String;Lcom/local/deepseekshell/v0;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity$c;->e()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    invoke-virtual {p0, p1, p2}, Lcom/local/deepseekshell/MainActivity;->O1(Ljava/lang/String;Lcom/local/deepseekshell/v0;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public c(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity$c;->e()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->C1(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public d(ZLandroid/webkit/ValueCallback;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/local/deepseekshell/MainActivity$c;->e()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 13
    .line 14
    invoke-static {v0}, Lcom/local/deepseekshell/MainActivity;->q1(Lcom/local/deepseekshell/MainActivity;)Landroid/webkit/ValueCallback;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 21
    .line 22
    invoke-static {v0}, Lcom/local/deepseekshell/MainActivity;->q1(Lcom/local/deepseekshell/MainActivity;)Landroid/webkit/ValueCallback;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-interface {v0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    :cond_1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 30
    .line 31
    invoke-static {v0, p2}, Lcom/local/deepseekshell/MainActivity;->u1(Lcom/local/deepseekshell/MainActivity;Landroid/webkit/ValueCallback;)V

    .line 32
    .line 33
    .line 34
    :try_start_0
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 35
    .line 36
    const/16 v2, 0xfc9

    invoke-static {v0, p1, v2}, Lcom/local/deepseekshell/AttachmentPicker;->start(Landroid/app/Activity;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :catch_0
    iget-object p1, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 73
    .line 74
    invoke-static {p1, v1}, Lcom/local/deepseekshell/MainActivity;->u1(Lcom/local/deepseekshell/MainActivity;Landroid/webkit/ValueCallback;)V

    .line 75
    .line 76
    .line 77
    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 81
    .line 82
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u7cfb\u7edf\u6587\u4ef6\u9009\u62e9\u5668"

    .line 83
    .line 84
    invoke-virtual {p0, p1}, Lcom/local/deepseekshell/MainActivity;->J4(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    return-void
.end method

.method public e()Z
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/local/deepseekshell/MainActivity;->j1(Lcom/local/deepseekshell/MainActivity;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-wide v2, p0, Lcom/local/deepseekshell/MainActivity$c;->a:J

    .line 11
    .line 12
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 13
    .line 14
    invoke-static {v0}, Lcom/local/deepseekshell/MainActivity;->i1(Lcom/local/deepseekshell/MainActivity;)J

    .line 15
    .line 16
    .line 17
    move-result-wide v4

    .line 18
    cmp-long v0, v2, v4

    .line 19
    .line 20
    if-nez v0, :cond_0

    .line 21
    .line 22
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->b:Ljava/lang/String;

    .line 23
    .line 24
    iget-object v2, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 25
    .line 26
    invoke-static {v2}, Lcom/local/deepseekshell/MainActivity;->m1(Lcom/local/deepseekshell/MainActivity;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_0

    .line 35
    .line 36
    iget-object v0, p0, Lcom/local/deepseekshell/MainActivity$c;->d:Lcom/local/deepseekshell/MainActivity;

    .line 37
    .line 38
    invoke-static {v0}, Lcom/local/deepseekshell/MainActivity;->o1(Lcom/local/deepseekshell/MainActivity;)Lcom/local/deepseekshell/e0;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    iget-object p0, p0, Lcom/local/deepseekshell/MainActivity$c;->c:[Lcom/local/deepseekshell/e0;

    .line 43
    .line 44
    aget-object p0, p0, v1

    .line 45
    .line 46
    if-ne v0, p0, :cond_0

    .line 47
    .line 48
    const/4 p0, 0x1

    .line 49
    return p0

    .line 50
    :cond_0
    return v1
.end method
