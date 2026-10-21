.class public final synthetic Lki;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcm0;


# instance fields
.field public final a:Lmi;

.field public final b:Lgi;


# direct methods
.method public constructor <init>(Lmi;Lgi;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lki;->a:Lmi;

    .line 5
    .line 6
    iput-object p2, p0, Lki;->b:Lgi;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lki;->b:Lgi;

    .line 2
    .line 3
    iget-object v1, v0, Lgi;->d:Lji;

    .line 4
    .line 5
    new-instance v2, Lrp0;

    .line 6
    .line 7
    iget-object p0, p0, Lki;->a:Lmi;

    .line 8
    .line 9
    invoke-direct {v2, v0, p0}, Lrp0;-><init>(Lgi;Lew1;)V

    .line 10
    .line 11
    .line 12
    invoke-interface {v1, v2}, Lji;->e(Lrp0;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method
