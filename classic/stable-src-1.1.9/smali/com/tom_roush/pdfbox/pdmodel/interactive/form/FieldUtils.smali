.class public abstract Lcom/tom_roush/pdfbox/pdmodel/interactive/form/FieldUtils;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(ILcom/tom_roush/pdfbox/cos/COSBase;)Ljava/util/List;
    .locals 6

    .line 1
    if-ltz p0, :cond_5

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-gt p0, v0, :cond_5

    .line 5
    .line 6
    instance-of v1, p1, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 7
    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    new-instance p0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 13
    .line 14
    .line 15
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 16
    .line 17
    invoke-virtual {p1}, Lcom/tom_roush/pdfbox/cos/COSString;->c()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    return-object p0

    .line 25
    :cond_0
    instance-of v0, p1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 26
    .line 27
    if-eqz v0, :cond_4

    .line 28
    .line 29
    new-instance v0, Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 32
    .line 33
    .line 34
    check-cast p1, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 35
    .line 36
    iget-object p1, p1, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    const/4 v2, 0x0

    .line 43
    :cond_1
    :goto_0
    if-ge v2, v1, :cond_3

    .line 44
    .line 45
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    add-int/lit8 v2, v2, 0x1

    .line 50
    .line 51
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 52
    .line 53
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 54
    .line 55
    if-eqz v4, :cond_2

    .line 56
    .line 57
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 58
    .line 59
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSString;->c()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_2
    instance-of v4, v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 68
    .line 69
    if-eqz v4, :cond_1

    .line 70
    .line 71
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSArray;

    .line 72
    .line 73
    iget-object v4, v3, Lcom/tom_roush/pdfbox/cos/COSArray;->c:Ljava/util/ArrayList;

    .line 74
    .line 75
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 76
    .line 77
    .line 78
    move-result v4

    .line 79
    add-int/lit8 v5, p0, 0x1

    .line 80
    .line 81
    if-lt v4, v5, :cond_1

    .line 82
    .line 83
    invoke-virtual {v3, p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 84
    .line 85
    .line 86
    move-result-object v4

    .line 87
    instance-of v4, v4, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 88
    .line 89
    if-eqz v4, :cond_1

    .line 90
    .line 91
    invoke-virtual {v3, p0}, Lcom/tom_roush/pdfbox/cos/COSArray;->z(I)Lcom/tom_roush/pdfbox/cos/COSBase;

    .line 92
    .line 93
    .line 94
    move-result-object v3

    .line 95
    check-cast v3, Lcom/tom_roush/pdfbox/cos/COSString;

    .line 96
    .line 97
    invoke-virtual {v3}, Lcom/tom_roush/pdfbox/cos/COSString;->c()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    goto :goto_0

    .line 105
    :cond_3
    return-object v0

    .line 106
    :cond_4
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 107
    .line 108
    return-object p0

    .line 109
    :cond_5
    const-string p0, "Only 0 and 1 are allowed as an index into two-element arrays"

    .line 110
    .line 111
    invoke-static {p0}, Lw9;->i(Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    const/4 p0, 0x0

    .line 115
    return-object p0
.end method
