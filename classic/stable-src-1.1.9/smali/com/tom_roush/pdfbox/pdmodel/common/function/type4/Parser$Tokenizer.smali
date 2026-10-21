.class final Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Ljava/lang/String;

.field public b:I

.field public c:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

.field public final d:Ljava/lang/StringBuilder;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object p2, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;->j:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 7
    .line 8
    new-instance p2, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->d:Ljava/lang/StringBuilder;

    .line 14
    .line 15
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a:Ljava/lang/String;

    .line 16
    .line 17
    return-void
.end method


# virtual methods
.method public final a()C
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a:Ljava/lang/String;

    .line 2
    .line 3
    iget p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b:I

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final b()Z
    .locals 1

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-ge v0, p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final c()C
    .locals 1

    .line 1
    iget v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iput v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b:I

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x4

    .line 14
    return p0

    .line 15
    :cond_0
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a()C

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0
.end method
