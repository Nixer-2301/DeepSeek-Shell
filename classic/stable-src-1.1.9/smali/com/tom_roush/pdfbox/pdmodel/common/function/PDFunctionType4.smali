.class public Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType4;
.super Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final p:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Operators;


# instance fields
.field public final o:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Operators;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Operators;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType4;->p:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Operators;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->c:Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;

    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDStream;->e()[B

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    new-instance v0, Ljava/lang/String;

    .line 11
    .line 12
    const-string v1, "ISO-8859-1"

    .line 13
    .line 14
    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-static {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType4;->o:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final f([F)[F
    .locals 6

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/ExecutionContext;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType4;->p:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Operators;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/ExecutionContext;-><init>(Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Operators;)V

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    :goto_0
    array-length v2, p1

    .line 10
    iget-object v3, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/ExecutionContext;->b:Ljava/util/Stack;

    .line 11
    .line 12
    if-ge v1, v2, :cond_1

    .line 13
    .line 14
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 15
    .line 16
    if-nez v2, :cond_0

    .line 17
    .line 18
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->h()Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    sget-object v4, Lcom/tom_roush/pdfbox/cos/COSName;->l1:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 23
    .line 24
    invoke-virtual {v2, v4}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->F(Lcom/tom_roush/pdfbox/cos/COSName;)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 29
    .line 30
    iput-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 31
    .line 32
    :cond_0
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k:Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 33
    .line 34
    new-instance v4, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 35
    .line 36
    invoke-direct {v4, v2, v1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 37
    .line 38
    .line 39
    aget v2, p1, v1

    .line 40
    .line 41
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 42
    .line 43
    .line 44
    move-result v5

    .line 45
    invoke-virtual {v4}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 46
    .line 47
    .line 48
    move-result v4

    .line 49
    invoke-static {v2, v5, v4}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->a(FFF)F

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-virtual {v3, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    add-int/lit8 v1, v1, 0x1

    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_1
    iget-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunctionType4;->o:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 64
    .line 65
    invoke-virtual {p1, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;->a(Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/ExecutionContext;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->j()I

    .line 69
    .line 70
    .line 71
    move-result p1

    .line 72
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->size()I

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    if-lt v1, p1, :cond_3

    .line 77
    .line 78
    new-array v1, p1, [F

    .line 79
    .line 80
    add-int/lit8 p1, p1, -0x1

    .line 81
    .line 82
    :goto_1
    if-ltz p1, :cond_2

    .line 83
    .line 84
    invoke-virtual {p0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->k()Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    new-instance v3, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;

    .line 89
    .line 90
    invoke-direct {v3, v2, p1}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;-><init>(Lcom/tom_roush/pdfbox/cos/COSArray;I)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/ExecutionContext;->b()F

    .line 94
    .line 95
    .line 96
    move-result v2

    .line 97
    aput v2, v1, p1

    .line 98
    .line 99
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->c()F

    .line 100
    .line 101
    .line 102
    move-result v4

    .line 103
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/pdmodel/common/PDRange;->a()F

    .line 104
    .line 105
    .line 106
    move-result v3

    .line 107
    invoke-static {v2, v4, v3}, Lcom/tom_roush/pdfbox/pdmodel/common/function/PDFunction;->a(FFF)F

    .line 108
    .line 109
    .line 110
    move-result v2

    .line 111
    aput v2, v1, p1

    .line 112
    .line 113
    add-int/lit8 p1, p1, -0x1

    .line 114
    .line 115
    goto :goto_1

    .line 116
    :cond_2
    return-object v1

    .line 117
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 118
    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    .line 120
    .line 121
    const-string v2, "The type 4 function returned "

    .line 122
    .line 123
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    const-string v1, " values but the Range entry indicates that "

    .line 130
    .line 131
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    const-string p1, " values be returned."

    .line 138
    .line 139
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    throw p0
.end method

.method public final i()I
    .locals 0

    .line 1
    const/4 p0, 0x4

    .line 2
    return p0
.end method
