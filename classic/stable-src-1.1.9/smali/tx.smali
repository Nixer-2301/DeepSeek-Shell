.class public final synthetic Ltx;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic a:Lyy0;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lyy0;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ltx;->a:Lyy0;

    .line 5
    .line 6
    iput p2, p0, Ltx;->b:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    iget v0, p0, Ltx;->b:I

    .line 2
    .line 3
    check-cast p1, Lhz0;

    .line 4
    .line 5
    iget-object p0, p0, Ltx;->a:Lyy0;

    .line 6
    .line 7
    invoke-static {p0, v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer;->g(Lyy0;ILhz0;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method
