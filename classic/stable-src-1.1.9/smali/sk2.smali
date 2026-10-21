.class public final synthetic Lsk2;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lo13;


# instance fields
.field public final synthetic a:Lh5;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lh5;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lsk2;->a:Lh5;

    .line 5
    .line 6
    iput p2, p0, Lsk2;->b:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final synthetic a(Ljava/lang/Object;)Lg23;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Throwable;

    .line 2
    .line 3
    iget-object p1, p0, Lsk2;->a:Lh5;

    .line 4
    .line 5
    iget p0, p0, Lsk2;->b:I

    .line 6
    .line 7
    invoke-virtual {p1, p0}, Lh5;->m(I)Lx03;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method
