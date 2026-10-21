.class public Lcom/google/android/datatransport/cct/CctBackendFactory;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public create(Lck;)Lmz0;
    .locals 2

    .line 1
    new-instance p0, Luf;

    .line 2
    .line 3
    move-object v0, p1

    .line 4
    check-cast v0, Lza;

    .line 5
    .line 6
    iget-object v0, v0, Lza;->a:Landroid/content/Context;

    .line 7
    .line 8
    check-cast p1, Lza;

    .line 9
    .line 10
    iget-object v1, p1, Lza;->b:Lah;

    .line 11
    .line 12
    iget-object p1, p1, Lza;->c:Lah;

    .line 13
    .line 14
    invoke-direct {p0, v0, v1, p1}, Luf;-><init>(Landroid/content/Context;Lah;Lah;)V

    .line 15
    .line 16
    .line 17
    return-object p0
.end method
