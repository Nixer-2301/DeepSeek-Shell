.class public Lcom/tom_roush/fontbox/cmap/CMap;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public a:I

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:I

.field public f:I

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/HashMap;

.field public final i:Ljava/util/HashMap;

.field public final j:Ljava/util/HashMap;

.field public final k:Ljava/util/ArrayList;

.field public l:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->a:I

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    iput-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->b:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->c:Ljava/lang/String;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->d:Ljava/lang/String;

    .line 13
    .line 14
    const/4 v0, 0x4

    .line 15
    iput v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->e:I

    .line 16
    .line 17
    new-instance v0, Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->g:Ljava/util/ArrayList;

    .line 23
    .line 24
    new-instance v0, Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->h:Ljava/util/HashMap;

    .line 30
    .line 31
    new-instance v0, Ljava/util/HashMap;

    .line 32
    .line 33
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->i:Ljava/util/HashMap;

    .line 37
    .line 38
    new-instance v0, Ljava/util/HashMap;

    .line 39
    .line 40
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->j:Ljava/util/HashMap;

    .line 44
    .line 45
    new-instance v0, Ljava/util/ArrayList;

    .line 46
    .line 47
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 48
    .line 49
    .line 50
    iput-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->k:Ljava/util/ArrayList;

    .line 51
    .line 52
    const/4 v0, -0x1

    .line 53
    iput v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->l:I

    .line 54
    .line 55
    return-void
.end method

.method public static c(I[B)I
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    if-ge v0, p0, :cond_0

    .line 4
    .line 5
    shl-int/lit8 v1, v1, 0x8

    .line 6
    .line 7
    aget-byte v2, p1, v0

    .line 8
    .line 9
    and-int/lit16 v2, v2, 0xff

    .line 10
    .line 11
    or-int/2addr v1, v2

    .line 12
    add-int/lit8 v0, v0, 0x1

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    return v1
.end method


# virtual methods
.method public final a(Ljava/lang/String;[B)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->i:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    array-length v0, p2

    .line 11
    const/4 v1, 0x0

    .line 12
    move v2, v1

    .line 13
    :goto_0
    if-ge v1, v0, :cond_0

    .line 14
    .line 15
    shl-int/lit8 v2, v2, 0x8

    .line 16
    .line 17
    aget-byte v3, p2, v1

    .line 18
    .line 19
    add-int/lit16 v3, v3, 0x100

    .line 20
    .line 21
    rem-int/lit16 v3, v3, 0x100

    .line 22
    .line 23
    or-int/2addr v2, v3

    .line 24
    add-int/lit8 v1, v1, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    iget-object p2, p0, Lcom/tom_roush/fontbox/cmap/CMap;->h:Ljava/util/HashMap;

    .line 28
    .line 29
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-virtual {p2, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    const-string p2, " "

    .line 37
    .line 38
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    if-eqz p1, :cond_1

    .line 43
    .line 44
    iput v2, p0, Lcom/tom_roush/fontbox/cmap/CMap;->l:I

    .line 45
    .line 46
    :cond_1
    return-void
.end method

.method public final b(I)I
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->j:Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Ljava/lang/Integer;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    :cond_0
    iget-object p0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->k:Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    const/4 v1, 0x0

    .line 27
    move v2, v1

    .line 28
    :cond_1
    if-ge v2, v0, :cond_3

    .line 29
    .line 30
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    add-int/lit8 v2, v2, 0x1

    .line 35
    .line 36
    check-cast v3, Lcom/tom_roush/fontbox/cmap/CIDRange;

    .line 37
    .line 38
    int-to-char v4, p1

    .line 39
    iget-char v5, v3, Lcom/tom_roush/fontbox/cmap/CIDRange;->a:C

    .line 40
    .line 41
    const/4 v6, -0x1

    .line 42
    if-gt v5, v4, :cond_2

    .line 43
    .line 44
    iget-char v7, v3, Lcom/tom_roush/fontbox/cmap/CIDRange;->b:C

    .line 45
    .line 46
    if-gt v4, v7, :cond_2

    .line 47
    .line 48
    iget v3, v3, Lcom/tom_roush/fontbox/cmap/CIDRange;->c:I

    .line 49
    .line 50
    sub-int/2addr v4, v5

    .line 51
    add-int/2addr v4, v3

    .line 52
    goto :goto_0

    .line 53
    :cond_2
    move v4, v6

    .line 54
    :goto_0
    if-eq v4, v6, :cond_1

    .line 55
    .line 56
    return v4

    .line 57
    :cond_3
    return v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/cmap/CMap;->b:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
