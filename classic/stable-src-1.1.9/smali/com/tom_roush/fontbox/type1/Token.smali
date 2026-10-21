.class Lcom/tom_roush/fontbox/type1/Token;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/fontbox/type1/Token$Kind;
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:[B

.field public final c:Lcom/tom_roush/fontbox/type1/Token$Kind;


# direct methods
.method public constructor <init>(CLcom/tom_roush/fontbox/type1/Token$Kind;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    iput-object p1, p0, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p2, p0, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/fontbox/type1/Token$Kind;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p2, p0, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 15
    iput-object p1, p0, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/tom_roush/fontbox/type1/Token;->b:[B

    .line 18
    sget-object p1, Lcom/tom_roush/fontbox/type1/Token$Kind;->t:Lcom/tom_roush/fontbox/type1/Token$Kind;

    iput-object p1, p0, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    float-to-int p0, p0

    .line 8
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 1
    sget-object v0, Lcom/tom_roush/fontbox/type1/Token$Kind;->t:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/tom_roush/fontbox/type1/Token;->c:Lcom/tom_roush/fontbox/type1/Token$Kind;

    .line 4
    .line 5
    if-ne v1, v0, :cond_0

    .line 6
    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    const-string v1, "Token[kind=CHARSTRING, data="

    .line 10
    .line 11
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Token;->b:[B

    .line 15
    .line 16
    array-length p0, p0

    .line 17
    const-string v1, " bytes]"

    .line 18
    .line 19
    invoke-static {v0, p0, v1}, Lyh;->k(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 25
    .line 26
    const-string v2, "Token[kind="

    .line 27
    .line 28
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    const-string v1, ", text="

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    iget-object p0, p0, Lcom/tom_roush/fontbox/type1/Token;->a:Ljava/lang/String;

    .line 40
    .line 41
    const-string v1, "]"

    .line 42
    .line 43
    invoke-static {v0, p0, v1}, Lqt0;->l(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0
.end method
