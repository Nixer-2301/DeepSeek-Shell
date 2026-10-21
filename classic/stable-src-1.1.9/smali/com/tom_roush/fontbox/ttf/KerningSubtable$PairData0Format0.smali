.class Lcom/tom_roush/fontbox/ttf/KerningSubtable$PairData0Format0;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/fontbox/ttf/KerningSubtable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PairData0Format0"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "[I>;"
    }
.end annotation


# instance fields
.field public c:[[I


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 3

    .line 1
    check-cast p1, [I

    .line 2
    .line 3
    check-cast p2, [I

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    aget v0, p1, p0

    .line 7
    .line 8
    aget v1, p2, p0

    .line 9
    .line 10
    if-ge v0, v1, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 v2, 0x1

    .line 14
    if-le v0, v1, :cond_1

    .line 15
    .line 16
    goto :goto_1

    .line 17
    :cond_1
    aget p1, p1, v2

    .line 18
    .line 19
    aget p2, p2, v2

    .line 20
    .line 21
    if-ge p1, p2, :cond_2

    .line 22
    .line 23
    :goto_0
    const/4 p0, -0x1

    .line 24
    return p0

    .line 25
    :cond_2
    if-le p1, p2, :cond_3

    .line 26
    .line 27
    :goto_1
    return v2

    .line 28
    :cond_3
    return p0
.end method
