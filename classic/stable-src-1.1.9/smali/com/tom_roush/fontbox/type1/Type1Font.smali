.class public final Lcom/tom_roush/fontbox/type1/Type1Font;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/fontbox/type1/Type1CharStringReader;
.implements Lcom/tom_roush/fontbox/EncodedFont;
.implements Lcom/tom_roush/fontbox/FontBoxFont;


# instance fields
.field public c:Ljava/lang/String;

.field public j:Lcom/tom_roush/fontbox/encoding/Encoding;

.field public k:Ljava/util/ArrayList;

.field public l:Ljava/util/ArrayList;

.field public m:Ljava/lang/String;

.field public final n:Ljava/util/ArrayList;

.field public final o:Ljava/util/LinkedHashMap;

.field public final p:Ljava/util/concurrent/ConcurrentHashMap;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->c:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    iput-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->j:Lcom/tom_roush/fontbox/encoding/Encoding;

    .line 10
    .line 11
    new-instance v1, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->k:Ljava/util/ArrayList;

    .line 17
    .line 18
    new-instance v1, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->l:Ljava/util/ArrayList;

    .line 24
    .line 25
    iput-object v0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->m:Ljava/lang/String;

    .line 26
    .line 27
    new-instance v0, Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 30
    .line 31
    .line 32
    new-instance v0, Ljava/util/ArrayList;

    .line 33
    .line 34
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 35
    .line 36
    .line 37
    new-instance v0, Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 40
    .line 41
    .line 42
    new-instance v0, Ljava/util/ArrayList;

    .line 43
    .line 44
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 45
    .line 46
    .line 47
    new-instance v0, Ljava/util/ArrayList;

    .line 48
    .line 49
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 50
    .line 51
    .line 52
    new-instance v0, Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    .line 56
    .line 57
    new-instance v0, Ljava/util/ArrayList;

    .line 58
    .line 59
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 60
    .line 61
    .line 62
    new-instance v0, Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 65
    .line 66
    .line 67
    new-instance v0, Ljava/util/ArrayList;

    .line 68
    .line 69
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 70
    .line 71
    .line 72
    iput-object v0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->n:Ljava/util/ArrayList;

    .line 73
    .line 74
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 75
    .line 76
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 77
    .line 78
    .line 79
    iput-object v0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->o:Ljava/util/LinkedHashMap;

    .line 80
    .line 81
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 82
    .line 83
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 84
    .line 85
    .line 86
    iput-object v0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 87
    .line 88
    return-void
.end method

.method public static e(Ljava/io/FileInputStream;)Lcom/tom_roush/fontbox/type1/Type1Font;
    .locals 6

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/pfb/PfbParser;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 9
    .line 10
    .line 11
    const v2, 0xffff

    .line 12
    .line 13
    .line 14
    new-array v2, v2, [B

    .line 15
    .line 16
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/4 v4, -0x1

    .line 21
    const/4 v5, 0x0

    .line 22
    if-eq v3, v4, :cond_0

    .line 23
    .line 24
    invoke-virtual {v1, v2, v5, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-virtual {v0, p0}, Lcom/tom_roush/fontbox/pfb/PfbParser;->a([B)V

    .line 33
    .line 34
    .line 35
    new-instance p0, Lcom/tom_roush/fontbox/type1/Type1Parser;

    .line 36
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    iget-object v1, v0, Lcom/tom_roush/fontbox/pfb/PfbParser;->a:[B

    .line 41
    .line 42
    iget-object v2, v0, Lcom/tom_roush/fontbox/pfb/PfbParser;->b:[I

    .line 43
    .line 44
    aget v2, v2, v5

    .line 45
    .line 46
    invoke-static {v1, v5, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    iget-object v2, v0, Lcom/tom_roush/fontbox/pfb/PfbParser;->a:[B

    .line 51
    .line 52
    iget-object v0, v0, Lcom/tom_roush/fontbox/pfb/PfbParser;->b:[I

    .line 53
    .line 54
    aget v3, v0, v5

    .line 55
    .line 56
    const/4 v4, 0x1

    .line 57
    aget v0, v0, v4

    .line 58
    .line 59
    add-int/2addr v0, v3

    .line 60
    invoke-static {v2, v3, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-virtual {p0, v1, v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->c([B[B)Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    return-object p0
.end method

.method public static f([B)Lcom/tom_roush/fontbox/type1/Type1Font;
    .locals 5

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/pfb/PfbParser;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p0}, Lcom/tom_roush/fontbox/pfb/PfbParser;->a([B)V

    .line 7
    .line 8
    .line 9
    new-instance p0, Lcom/tom_roush/fontbox/type1/Type1Parser;

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iget-object v1, v0, Lcom/tom_roush/fontbox/pfb/PfbParser;->a:[B

    .line 15
    .line 16
    iget-object v2, v0, Lcom/tom_roush/fontbox/pfb/PfbParser;->b:[I

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    aget v2, v2, v3

    .line 20
    .line 21
    invoke-static {v1, v3, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    iget-object v2, v0, Lcom/tom_roush/fontbox/pfb/PfbParser;->a:[B

    .line 26
    .line 27
    iget-object v0, v0, Lcom/tom_roush/fontbox/pfb/PfbParser;->b:[I

    .line 28
    .line 29
    aget v3, v0, v3

    .line 30
    .line 31
    const/4 v4, 0x1

    .line 32
    aget v0, v0, v4

    .line 33
    .line 34
    add-int/2addr v0, v3

    .line 35
    invoke-static {v2, v3, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {p0, v1, v0}, Lcom/tom_roush/fontbox/type1/Type1Parser;->c([B[B)Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0
.end method

.method public static h([B[B)Lcom/tom_roush/fontbox/type1/Type1Font;
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/type1/Type1Parser;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Parser;->c([B[B)Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method


# virtual methods
.method public final a()Lcom/tom_roush/fontbox/encoding/Encoding;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->j:Lcom/tom_roush/fontbox/encoding/Encoding;

    .line 2
    .line 3
    return-object p0
.end method

.method public final b(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/Type1CharString;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->p:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    check-cast v1, Lcom/tom_roush/fontbox/cff/Type1CharString;

    .line 8
    .line 9
    if-nez v1, :cond_1

    .line 10
    .line 11
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->o:Ljava/util/LinkedHashMap;

    .line 12
    .line 13
    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, [B

    .line 18
    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    const-string v2, ".notdef"

    .line 22
    .line 23
    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    move-object v2, v1

    .line 28
    check-cast v2, [B

    .line 29
    .line 30
    :cond_0
    new-instance v1, Lcom/tom_roush/fontbox/cff/Type1CharStringParser;

    .line 31
    .line 32
    iget-object v3, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->c:Ljava/lang/String;

    .line 33
    .line 34
    invoke-direct {v1, v3, p1}, Lcom/tom_roush/fontbox/cff/Type1CharStringParser;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    new-instance v3, Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 40
    .line 41
    .line 42
    iget-object v4, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->n:Ljava/util/ArrayList;

    .line 43
    .line 44
    invoke-virtual {v1, v2, v4, v3}, Lcom/tom_roush/fontbox/cff/Type1CharStringParser;->a([BLjava/util/List;Ljava/util/ArrayList;)V

    .line 45
    .line 46
    .line 47
    new-instance v1, Lcom/tom_roush/fontbox/cff/Type1CharString;

    .line 48
    .line 49
    iget-object v2, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->c:Ljava/lang/String;

    .line 50
    .line 51
    invoke-direct {v1, p0, v2, p1}, Lcom/tom_roush/fontbox/cff/Type1CharString;-><init>(Lcom/tom_roush/fontbox/type1/Type1CharStringReader;Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    iput-object v3, v1, Lcom/tom_roush/fontbox/cff/Type1CharString;->j:Ljava/util/ArrayList;

    .line 55
    .line 56
    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    :cond_1
    return-object v1
.end method

.method public final c()Ljava/util/List;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->k:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final d()Lcom/tom_roush/fontbox/util/BoundingBox;
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/fontbox/util/BoundingBox;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->l:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Lcom/tom_roush/fontbox/util/BoundingBox;-><init>(Ljava/util/List;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final g(Ljava/lang/String;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->o:Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->c:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final m(Ljava/lang/String;)F
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Font;->b(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/Type1CharString;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->b()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    int-to-float p0, p0

    .line 10
    return p0
.end method

.method public final n(Ljava/lang/String;)Landroid/graphics/Path;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/type1/Type1Font;->b(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/Type1CharString;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/cff/Type1CharString;->a()Landroid/graphics/Path;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-class v1, Lcom/tom_roush/fontbox/type1/Type1Font;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string v1, "[fontName="

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->c:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string v1, ", fullName="

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->m:Ljava/lang/String;

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string v1, ", encoding="

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->j:Lcom/tom_roush/fontbox/encoding/Encoding;

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    const-string v1, ", charStringsDict="

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Type1Font;->o:Ljava/util/LinkedHashMap;

    .line 51
    .line 52
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    const-string p0, "]"

    .line 56
    .line 57
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    return-object p0
.end method
