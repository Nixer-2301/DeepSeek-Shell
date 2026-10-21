.class public final synthetic Lcw0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lew0;

.field public final synthetic j:I

.field public final synthetic k:I


# direct methods
.method public synthetic constructor <init>(Lew0;II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcw0;->c:Lew0;

    .line 5
    .line 6
    iput p2, p0, Lcw0;->j:I

    .line 7
    .line 8
    iput p3, p0, Lcw0;->k:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcw0;->c:Lew0;

    .line 2
    .line 3
    iget v1, p0, Lcw0;->j:I

    .line 4
    .line 5
    iput v1, v0, Lew0;->j:I

    .line 6
    .line 7
    iget p0, p0, Lcw0;->k:I

    .line 8
    .line 9
    iput p0, v0, Lew0;->k:I

    .line 10
    .line 11
    invoke-virtual {v0}, Lew0;->b()V

    .line 12
    .line 13
    .line 14
    return-void
.end method
