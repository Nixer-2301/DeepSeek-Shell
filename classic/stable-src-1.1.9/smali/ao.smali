.class public final Lao;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final f:Ljava/util/logging/Logger;


# instance fields
.field public final a:Lv6;

.field public final b:Ljava/util/concurrent/Executor;

.field public final c:Lef0;

.field public final d:Lfq0;

.field public final e:Lfq0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-class v0, Loz0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Lao;->f:Ljava/util/logging/Logger;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Lef0;Lv6;Lfq0;Lfq0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lao;->b:Ljava/util/concurrent/Executor;

    .line 5
    .line 6
    iput-object p2, p0, Lao;->c:Lef0;

    .line 7
    .line 8
    iput-object p3, p0, Lao;->a:Lv6;

    .line 9
    .line 10
    iput-object p4, p0, Lao;->d:Lfq0;

    .line 11
    .line 12
    iput-object p5, p0, Lao;->e:Lfq0;

    .line 13
    .line 14
    return-void
.end method
