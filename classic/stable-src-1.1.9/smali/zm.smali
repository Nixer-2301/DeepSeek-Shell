.class public final Lzm;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Llw;

.field public final b:Llw;

.field public final c:I

.field public final d:I

.field public final e:Ly8;

.field public final f:La9;

.field public final g:Lzx0;

.field public final h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Llw;Llw;IILy8;La9;Lzx0;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lzm;->a:Llw;

    .line 5
    .line 6
    iput-object p2, p0, Lzm;->b:Llw;

    .line 7
    .line 8
    iput p3, p0, Lzm;->c:I

    .line 9
    .line 10
    iput p4, p0, Lzm;->d:I

    .line 11
    .line 12
    iput-object p5, p0, Lzm;->e:Ly8;

    .line 13
    .line 14
    iput-object p6, p0, Lzm;->f:La9;

    .line 15
    .line 16
    iput-object p7, p0, Lzm;->g:Lzx0;

    .line 17
    .line 18
    iput-object p8, p0, Lzm;->h:Ljava/lang/Object;

    .line 19
    .line 20
    return-void
.end method

.method public static a(Lzm;Ly8;)Lzm;
    .locals 9

    .line 1
    new-instance v0, Lzm;

    .line 2
    .line 3
    iget-object v1, p0, Lzm;->a:Llw;

    .line 4
    .line 5
    iget-object v2, p0, Lzm;->b:Llw;

    .line 6
    .line 7
    iget v3, p0, Lzm;->c:I

    .line 8
    .line 9
    iget v4, p0, Lzm;->d:I

    .line 10
    .line 11
    iget-object v6, p0, Lzm;->f:La9;

    .line 12
    .line 13
    iget-object v7, p0, Lzm;->g:Lzx0;

    .line 14
    .line 15
    iget-object v8, p0, Lzm;->h:Ljava/lang/Object;

    .line 16
    .line 17
    move-object v5, p1

    .line 18
    invoke-direct/range {v0 .. v8}, Lzm;-><init>(Llw;Llw;IILy8;La9;Lzx0;Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    return-object v0
.end method

.method public static b(Lzm;)Z
    .locals 1

    .line 1
    iget-object p0, p0, Lzm;->a:Llw;

    .line 2
    .line 3
    iget-object p0, p0, Llw;->o:Ljava/lang/String;

    .line 4
    .line 5
    const-string v0, "audio/raw"

    .line 6
    .line 7
    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method
