.class public final synthetic Lq90;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic a:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic b:J

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lq90;->a:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-wide p2, p0, Lq90;->b:J

    .line 7
    .line 8
    iput-object p4, p0, Lq90;->c:Ljava/lang/String;

    .line 9
    .line 10
    iput-boolean p5, p0, Lq90;->d:Z

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 5

    .line 1
    iget-object v0, p0, Lq90;->c:Ljava/lang/String;

    .line 2
    .line 3
    iget-boolean v1, p0, Lq90;->d:Z

    .line 4
    .line 5
    iget-object v2, p0, Lq90;->a:Lcom/local/deepseekshell/MainActivity;

    .line 6
    .line 7
    iget-wide v3, p0, Lq90;->b:J

    .line 8
    .line 9
    invoke-static {v2, v3, v4, v0, v1}, Lcom/local/deepseekshell/MainActivity;->e1(Lcom/local/deepseekshell/MainActivity;JLjava/lang/String;Z)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method
