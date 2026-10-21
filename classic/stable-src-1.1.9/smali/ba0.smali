.class public final synthetic Lba0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:Lcom/local/deepseekshell/MainActivity;

.field public final synthetic b:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic c:J

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/local/deepseekshell/MainActivity;Ljava/util/concurrent/atomic/AtomicBoolean;JLjava/lang/String;Landroid/app/AlertDialog;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lba0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lba0;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 7
    .line 8
    iput-wide p3, p0, Lba0;->c:J

    .line 9
    .line 10
    iput-object p5, p0, Lba0;->d:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p6, p0, Lba0;->e:Landroid/app/AlertDialog;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 7

    .line 1
    iget-object v2, p0, Lba0;->e:Landroid/app/AlertDialog;

    .line 2
    .line 3
    move-object v4, p1

    .line 4
    check-cast v4, Ljava/lang/Boolean;

    .line 5
    .line 6
    iget-wide v0, p0, Lba0;->c:J

    .line 7
    .line 8
    iget-object v3, p0, Lba0;->a:Lcom/local/deepseekshell/MainActivity;

    .line 9
    .line 10
    iget-object v5, p0, Lba0;->d:Ljava/lang/String;

    .line 11
    .line 12
    iget-object v6, p0, Lba0;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 13
    .line 14
    invoke-static/range {v0 .. v6}, Lcom/local/deepseekshell/MainActivity;->M(JLandroid/app/AlertDialog;Lcom/local/deepseekshell/MainActivity;Ljava/lang/Boolean;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
