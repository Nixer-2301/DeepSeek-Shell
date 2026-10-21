.class public final Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;
.super Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$AbstractSyntaxHandler;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final c:Ljava/util/regex/Pattern;

.field public static final d:Ljava/util/regex/Pattern;


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

.field public final b:Ljava/util/Stack;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "[\\+\\-]?\\d+"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->c:Ljava/util/regex/Pattern;

    .line 8
    .line 9
    const-string v0, "[\\-]?\\d*\\.\\d*([Ee]\\-?\\d+)?"

    .line 10
    .line 11
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->d:Ljava/util/regex/Pattern;

    .line 16
    .line 17
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 5
    .line 6
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->a:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 10
    .line 11
    new-instance v1, Ljava/util/Stack;

    .line 12
    .line 13
    invoke-direct {v1}, Ljava/util/Stack;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->b:Ljava/util/Stack;

    .line 17
    .line 18
    invoke-virtual {v1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;
    .locals 11

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;

    .line 7
    .line 8
    invoke-direct {v1, p0, v0}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;-><init>(Ljava/lang/String;Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;)V

    .line 9
    .line 10
    .line 11
    :cond_0
    :goto_0
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b()Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_c

    .line 16
    .line 17
    const/4 p0, 0x0

    .line 18
    iget-object v2, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->d:Ljava/lang/StringBuilder;

    .line 19
    .line 20
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a()C

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    const/16 v3, 0xc

    .line 28
    .line 29
    const/16 v4, 0x9

    .line 30
    .line 31
    const/16 v5, 0x20

    .line 32
    .line 33
    const/16 v6, 0xd

    .line 34
    .line 35
    const/16 v7, 0xa

    .line 36
    .line 37
    if-eqz p0, :cond_3

    .line 38
    .line 39
    if-eq p0, v5, :cond_3

    .line 40
    .line 41
    const/16 v8, 0x25

    .line 42
    .line 43
    if-eq p0, v8, :cond_2

    .line 44
    .line 45
    if-eq p0, v4, :cond_3

    .line 46
    .line 47
    if-eq p0, v7, :cond_1

    .line 48
    .line 49
    if-eq p0, v3, :cond_1

    .line 50
    .line 51
    if-eq p0, v6, :cond_1

    .line 52
    .line 53
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;->l:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 54
    .line 55
    iput-object p0, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_1
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;->c:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 59
    .line 60
    iput-object p0, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_2
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;->k:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 64
    .line 65
    iput-object p0, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_3
    sget-object p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;->j:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 69
    .line 70
    iput-object p0, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 71
    .line 72
    :goto_1
    iget-object p0, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$State;

    .line 73
    .line 74
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 75
    .line 76
    .line 77
    move-result p0

    .line 78
    const/4 v8, 0x4

    .line 79
    const/4 v9, 0x1

    .line 80
    if-eqz p0, :cond_9

    .line 81
    .line 82
    if-eq p0, v9, :cond_7

    .line 83
    .line 84
    const/4 v9, 0x2

    .line 85
    if-eq p0, v9, :cond_6

    .line 86
    .line 87
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a()C

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    const/16 v9, 0x7b

    .line 95
    .line 96
    if-eq p0, v9, :cond_5

    .line 97
    .line 98
    const/16 v10, 0x7d

    .line 99
    .line 100
    if-eq p0, v10, :cond_5

    .line 101
    .line 102
    :goto_2
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b()Z

    .line 103
    .line 104
    .line 105
    move-result p0

    .line 106
    if-eqz p0, :cond_4

    .line 107
    .line 108
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c()C

    .line 109
    .line 110
    .line 111
    move-result p0

    .line 112
    if-eqz p0, :cond_4

    .line 113
    .line 114
    if-eq p0, v8, :cond_4

    .line 115
    .line 116
    if-eq p0, v5, :cond_4

    .line 117
    .line 118
    if-eq p0, v9, :cond_4

    .line 119
    .line 120
    if-eq p0, v10, :cond_4

    .line 121
    .line 122
    if-eq p0, v4, :cond_4

    .line 123
    .line 124
    if-eq p0, v7, :cond_4

    .line 125
    .line 126
    if-eq p0, v3, :cond_4

    .line 127
    .line 128
    if-eq p0, v6, :cond_4

    .line 129
    .line 130
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    goto :goto_2

    .line 134
    :cond_4
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->b(Ljava/lang/StringBuilder;)V

    .line 135
    .line 136
    .line 137
    goto :goto_0

    .line 138
    :cond_5
    invoke-virtual {v0, v2}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->b(Ljava/lang/StringBuilder;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c()C

    .line 142
    .line 143
    .line 144
    goto/16 :goto_0

    .line 145
    .line 146
    :cond_6
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a()C

    .line 147
    .line 148
    .line 149
    move-result p0

    .line 150
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    :goto_3
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b()Z

    .line 154
    .line 155
    .line 156
    move-result p0

    .line 157
    if-eqz p0, :cond_0

    .line 158
    .line 159
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c()C

    .line 160
    .line 161
    .line 162
    move-result p0

    .line 163
    if-eq p0, v7, :cond_0

    .line 164
    .line 165
    if-eq p0, v3, :cond_0

    .line 166
    .line 167
    if-eq p0, v6, :cond_0

    .line 168
    .line 169
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    goto :goto_3

    .line 173
    :cond_7
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a()C

    .line 174
    .line 175
    .line 176
    move-result p0

    .line 177
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    :goto_4
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b()Z

    .line 181
    .line 182
    .line 183
    move-result p0

    .line 184
    if-eqz p0, :cond_0

    .line 185
    .line 186
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c()C

    .line 187
    .line 188
    .line 189
    move-result p0

    .line 190
    if-eqz p0, :cond_8

    .line 191
    .line 192
    if-eq p0, v4, :cond_8

    .line 193
    .line 194
    if-eq p0, v5, :cond_8

    .line 195
    .line 196
    goto/16 :goto_0

    .line 197
    .line 198
    :cond_8
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    goto :goto_4

    .line 202
    :cond_9
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a()C

    .line 203
    .line 204
    .line 205
    move-result p0

    .line 206
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 207
    .line 208
    .line 209
    if-ne p0, v6, :cond_b

    .line 210
    .line 211
    iget p0, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b:I

    .line 212
    .line 213
    iget-object v3, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->a:Ljava/lang/String;

    .line 214
    .line 215
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 216
    .line 217
    .line 218
    move-result v4

    .line 219
    sub-int/2addr v4, v9

    .line 220
    if-ge p0, v4, :cond_a

    .line 221
    .line 222
    iget p0, v1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->b:I

    .line 223
    .line 224
    add-int/2addr p0, v9

    .line 225
    invoke-virtual {v3, p0}, Ljava/lang/String;->charAt(I)C

    .line 226
    .line 227
    .line 228
    move-result v8

    .line 229
    :cond_a
    if-ne v8, v7, :cond_b

    .line 230
    .line 231
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c()C

    .line 232
    .line 233
    .line 234
    move-result p0

    .line 235
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    :cond_b
    invoke-virtual {v1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/Parser$Tokenizer;->c()C

    .line 239
    .line 240
    .line 241
    goto/16 :goto_0

    .line 242
    .line 243
    :cond_c
    iget-object p0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->a:Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 244
    .line 245
    return-object p0
.end method


# virtual methods
.method public final b(Ljava/lang/StringBuilder;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const-string v0, "{"

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->b:Ljava/util/Stack;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    new-instance p1, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 16
    .line 17
    invoke-direct {p1}, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 25
    .line 26
    iget-object v0, v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;->a:Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_0
    const-string v0, "}"

    .line 36
    .line 37
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-eqz v0, :cond_1

    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :cond_1
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->c:Ljava/util/regex/Pattern;

    .line 48
    .line 49
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    if-eqz v0, :cond_3

    .line 58
    .line 59
    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 64
    .line 65
    const-string v0, "+"

    .line 66
    .line 67
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    if-eqz v0, :cond_2

    .line 72
    .line 73
    const/4 v0, 0x1

    .line 74
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    :cond_2
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 79
    .line 80
    .line 81
    move-result p1

    .line 82
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;->a:Ljava/util/ArrayList;

    .line 83
    .line 84
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :cond_3
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequenceBuilder;->d:Ljava/util/regex/Pattern;

    .line 93
    .line 94
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    if-eqz v0, :cond_4

    .line 103
    .line 104
    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 109
    .line 110
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 111
    .line 112
    .line 113
    move-result p1

    .line 114
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;->a:Ljava/util/ArrayList;

    .line 115
    .line 116
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    :cond_4
    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    check-cast p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;

    .line 129
    .line 130
    iget-object p0, p0, Lcom/tom_roush/pdfbox/pdmodel/common/function/type4/InstructionSequence;->a:Ljava/util/ArrayList;

    .line 131
    .line 132
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    return-void
.end method
