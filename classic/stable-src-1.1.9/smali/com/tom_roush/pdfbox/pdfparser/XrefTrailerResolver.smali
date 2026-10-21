.class public Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;,
        Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;
    }
.end annotation


# instance fields
.field public final a:Ljava/util/HashMap;

.field public b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

.field public c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->a:Ljava/util/HashMap;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 13
    .line 14
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final a(JLcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XRefType;)V
    .locals 0

    .line 1
    new-instance p3, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 2
    .line 3
    invoke-direct {p3}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p3, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 7
    .line 8
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    iget-object p2, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 13
    .line 14
    iget-object p3, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->a:Ljava/util/HashMap;

    .line 15
    .line 16
    invoke-virtual {p3, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 20
    .line 21
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public final b(J)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 2
    .line 3
    const-string v1, "PdfBox-Android"

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const-string p0, "Method must be called only ones with last startxref value."

    .line 8
    .line 9
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    new-instance v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 14
    .line 15
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 19
    .line 20
    new-instance v2, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 21
    .line 22
    invoke-direct {v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object v2, v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 26
    .line 27
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    iget-object v2, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->a:Ljava/util/HashMap;

    .line 32
    .line 33
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    check-cast v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 38
    .line 39
    new-instance v3, Ljava/util/ArrayList;

    .line 40
    .line 41
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 42
    .line 43
    .line 44
    if-nez v0, :cond_1

    .line 45
    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    const-string v4, "Did not found XRef object at specified startxref position "

    .line 49
    .line 50
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 68
    .line 69
    .line 70
    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 71
    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_1
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 75
    .line 76
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    :cond_2
    iget-object p1, v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 87
    .line 88
    if-eqz p1, :cond_5

    .line 89
    .line 90
    sget-object p2, Lcom/tom_roush/pdfbox/cos/COSName;->W3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 91
    .line 92
    invoke-virtual {p1, p2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->N(Lcom/tom_roush/pdfbox/cos/COSName;)J

    .line 93
    .line 94
    .line 95
    move-result-wide p1

    .line 96
    const-wide/16 v4, -0x1

    .line 97
    .line 98
    cmp-long v0, p1, v4

    .line 99
    .line 100
    if-nez v0, :cond_3

    .line 101
    .line 102
    goto :goto_0

    .line 103
    :cond_3
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    check-cast v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 112
    .line 113
    if-nez v0, :cond_4

    .line 114
    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    .line 116
    .line 117
    const-string v4, "Did not found XRef object pointed to by \'Prev\' key at position "

    .line 118
    .line 119
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    .line 131
    .line 132
    goto :goto_0

    .line 133
    :cond_4
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 141
    .line 142
    .line 143
    move-result p1

    .line 144
    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    .line 145
    .line 146
    .line 147
    move-result p2

    .line 148
    if-lt p1, p2, :cond_2

    .line 149
    .line 150
    :cond_5
    :goto_0
    invoke-static {v3}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 151
    .line 152
    .line 153
    :goto_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 154
    .line 155
    .line 156
    move-result p1

    .line 157
    const/4 p2, 0x0

    .line 158
    :goto_2
    if-ge p2, p1, :cond_7

    .line 159
    .line 160
    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    add-int/lit8 p2, p2, 0x1

    .line 165
    .line 166
    check-cast v0, Ljava/lang/Long;

    .line 167
    .line 168
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    check-cast v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 173
    .line 174
    iget-object v1, v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 175
    .line 176
    if-eqz v1, :cond_6

    .line 177
    .line 178
    iget-object v4, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 179
    .line 180
    iget-object v4, v4, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 181
    .line 182
    invoke-virtual {v4, v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->c(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 183
    .line 184
    .line 185
    :cond_6
    iget-object v1, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->c:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 186
    .line 187
    iget-object v1, v1, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->b:Ljava/util/HashMap;

    .line 188
    .line 189
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->b:Ljava/util/HashMap;

    .line 190
    .line 191
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 192
    .line 193
    .line 194
    goto :goto_2

    .line 195
    :cond_7
    return-void
.end method

.method public final c(Lcom/tom_roush/pdfbox/cos/COSObjectKey;J)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance p0, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string p2, "Cannot add XRef entry for \'"

    .line 8
    .line 9
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget-wide p1, p1, Lcom/tom_roush/pdfbox/cos/COSObjectKey;->c:J

    .line 13
    .line 14
    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string p1, "\' because XRef start was not signalled."

    .line 18
    .line 19
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const-string p1, "PdfBox-Android"

    .line 27
    .line 28
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_0
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->b:Ljava/util/HashMap;

    .line 33
    .line 34
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-nez v0, :cond_1

    .line 39
    .line 40
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver;->b:Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;

    .line 41
    .line 42
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdfparser/XrefTrailerResolver$XrefTrailerObj;->b:Ljava/util/HashMap;

    .line 43
    .line 44
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 45
    .line 46
    .line 47
    move-result-object p2

    .line 48
    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    :cond_1
    return-void
.end method
