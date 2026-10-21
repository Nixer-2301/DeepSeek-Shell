.class public final Ldm0;
.super Lc1;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ldm0;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final c:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public final k:Llq1;

.field public final l:Lja;

.field public final m:Lia;

.field public final n:Lka;

.field public final o:Lga;

.field public final p:Ljava/lang/String;

.field public q:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Llk1;

    .line 2
    .line 3
    const/16 v1, 0x15

    .line 4
    .line 5
    invoke-direct {v0, v1}, Llk1;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Ldm0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[BLja;Lia;Lka;Lga;Ljava/lang/String;)V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    if-nez p3, :cond_0

    .line 4
    .line 5
    move-object p3, v1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    array-length v2, p3

    .line 8
    invoke-static {p3, v0, v2}, Lmq1;->k([BII)Llq1;

    .line 9
    .line 10
    .line 11
    move-result-object p3

    .line 12
    :goto_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    if-eqz p4, :cond_2

    .line 17
    .line 18
    if-nez p5, :cond_2

    .line 19
    .line 20
    if-eqz p6, :cond_1

    .line 21
    .line 22
    goto :goto_2

    .line 23
    :cond_1
    :goto_1
    move v3, v2

    .line 24
    goto :goto_3

    .line 25
    :cond_2
    :goto_2
    if-nez p4, :cond_3

    .line 26
    .line 27
    if-eqz p5, :cond_3

    .line 28
    .line 29
    if-eqz p6, :cond_1

    .line 30
    .line 31
    :cond_3
    if-nez p4, :cond_4

    .line 32
    .line 33
    if-nez p5, :cond_4

    .line 34
    .line 35
    if-eqz p6, :cond_4

    .line 36
    .line 37
    goto :goto_1

    .line 38
    :cond_4
    move v3, v0

    .line 39
    :goto_3
    const-string v4, "Must provide a response object."

    .line 40
    .line 41
    invoke-static {v4, v3}, Lxa2;->a(Ljava/lang/String;Z)V

    .line 42
    .line 43
    .line 44
    if-nez p6, :cond_5

    .line 45
    .line 46
    if-eqz p1, :cond_6

    .line 47
    .line 48
    if-eqz p3, :cond_6

    .line 49
    .line 50
    :cond_5
    move v0, v2

    .line 51
    :cond_6
    const-string v2, "Must provide id and rawId if not an error response."

    .line 52
    .line 53
    invoke-static {v2, v0}, Lxa2;->a(Ljava/lang/String;Z)V

    .line 54
    .line 55
    .line 56
    iput-object p1, p0, Ldm0;->c:Ljava/lang/String;

    .line 57
    .line 58
    iput-object p2, p0, Ldm0;->j:Ljava/lang/String;

    .line 59
    .line 60
    iput-object p3, p0, Ldm0;->k:Llq1;

    .line 61
    .line 62
    iput-object p4, p0, Ldm0;->l:Lja;

    .line 63
    .line 64
    iput-object p5, p0, Ldm0;->m:Lia;

    .line 65
    .line 66
    iput-object p6, p0, Ldm0;->n:Lka;

    .line 67
    .line 68
    iput-object p7, p0, Ldm0;->o:Lga;

    .line 69
    .line 70
    iput-object p8, p0, Ldm0;->p:Ljava/lang/String;

    .line 71
    .line 72
    iput-object v1, p0, Ldm0;->q:Ljava/lang/String;

    .line 73
    .line 74
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    instance-of v0, p1, Ldm0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    check-cast p1, Ldm0;

    .line 7
    .line 8
    iget-object v0, p0, Ldm0;->c:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v1, p1, Ldm0;->c:Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    iget-object v0, p0, Ldm0;->j:Ljava/lang/String;

    .line 19
    .line 20
    iget-object v1, p1, Ldm0;->j:Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    iget-object v0, p0, Ldm0;->k:Llq1;

    .line 29
    .line 30
    iget-object v1, p1, Ldm0;->k:Llq1;

    .line 31
    .line 32
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_1

    .line 37
    .line 38
    iget-object v0, p0, Ldm0;->l:Lja;

    .line 39
    .line 40
    iget-object v1, p1, Ldm0;->l:Lja;

    .line 41
    .line 42
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    iget-object v0, p0, Ldm0;->m:Lia;

    .line 49
    .line 50
    iget-object v1, p1, Ldm0;->m:Lia;

    .line 51
    .line 52
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_1

    .line 57
    .line 58
    iget-object v0, p0, Ldm0;->n:Lka;

    .line 59
    .line 60
    iget-object v1, p1, Ldm0;->n:Lka;

    .line 61
    .line 62
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-eqz v0, :cond_1

    .line 67
    .line 68
    iget-object v0, p0, Ldm0;->o:Lga;

    .line 69
    .line 70
    iget-object v1, p1, Ldm0;->o:Lga;

    .line 71
    .line 72
    invoke-static {v0, v1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    if-eqz v0, :cond_1

    .line 77
    .line 78
    iget-object p0, p0, Ldm0;->p:Ljava/lang/String;

    .line 79
    .line 80
    iget-object p1, p1, Ldm0;->p:Ljava/lang/String;

    .line 81
    .line 82
    invoke-static {p0, p1}, Lja2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    if-eqz p0, :cond_1

    .line 87
    .line 88
    const/4 p0, 0x1

    .line 89
    return p0

    .line 90
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 91
    return p0
.end method

.method public final hashCode()I
    .locals 8

    .line 1
    iget-object v6, p0, Ldm0;->o:Lga;

    .line 2
    .line 3
    iget-object v7, p0, Ldm0;->p:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v0, p0, Ldm0;->c:Ljava/lang/String;

    .line 6
    .line 7
    iget-object v1, p0, Ldm0;->j:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v2, p0, Ldm0;->k:Llq1;

    .line 10
    .line 11
    iget-object v3, p0, Ldm0;->m:Lia;

    .line 12
    .line 13
    iget-object v4, p0, Ldm0;->l:Lja;

    .line 14
    .line 15
    iget-object v5, p0, Ldm0;->n:Lka;

    .line 16
    .line 17
    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 10

    .line 1
    iget-object v0, p0, Ldm0;->k:Llq1;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    invoke-virtual {v0}, Lmq1;->m()[B

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :goto_0
    invoke-static {v0}, Lrw1;->b([B)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v1, p0, Ldm0;->l:Lja;

    .line 16
    .line 17
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    iget-object v2, p0, Ldm0;->m:Lia;

    .line 22
    .line 23
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    iget-object v3, p0, Ldm0;->n:Lka;

    .line 28
    .line 29
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    iget-object v4, p0, Ldm0;->o:Lga;

    .line 34
    .line 35
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    iget-object v5, p0, Ldm0;->c:Ljava/lang/String;

    .line 40
    .line 41
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v6

    .line 45
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 46
    .line 47
    .line 48
    move-result v6

    .line 49
    iget-object v7, p0, Ldm0;->j:Ljava/lang/String;

    .line 50
    .line 51
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v8

    .line 55
    add-int/lit8 v6, v6, 0x25

    .line 56
    .line 57
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    .line 58
    .line 59
    .line 60
    move-result v8

    .line 61
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v9

    .line 65
    add-int/2addr v6, v8

    .line 66
    add-int/lit8 v6, v6, 0xb

    .line 67
    .line 68
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 69
    .line 70
    .line 71
    move-result v8

    .line 72
    add-int/2addr v8, v6

    .line 73
    add-int/lit8 v8, v8, 0x15

    .line 74
    .line 75
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 76
    .line 77
    .line 78
    move-result v6

    .line 79
    add-int/2addr v6, v8

    .line 80
    add-int/lit8 v6, v6, 0x11

    .line 81
    .line 82
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 83
    .line 84
    .line 85
    move-result v8

    .line 86
    add-int/2addr v8, v6

    .line 87
    add-int/lit8 v8, v8, 0x12

    .line 88
    .line 89
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 90
    .line 91
    .line 92
    move-result v6

    .line 93
    add-int/2addr v6, v8

    .line 94
    add-int/lit8 v6, v6, 0x1c

    .line 95
    .line 96
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 97
    .line 98
    .line 99
    move-result v8

    .line 100
    add-int/2addr v8, v6

    .line 101
    iget-object p0, p0, Ldm0;->p:Ljava/lang/String;

    .line 102
    .line 103
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v6

    .line 107
    add-int/lit8 v8, v8, 0x1d

    .line 108
    .line 109
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 110
    .line 111
    .line 112
    move-result v6

    .line 113
    add-int/2addr v6, v8

    .line 114
    new-instance v8, Ljava/lang/StringBuilder;

    .line 115
    .line 116
    add-int/lit8 v6, v6, 0x2

    .line 117
    .line 118
    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 119
    .line 120
    .line 121
    const-string v6, "PublicKeyCredential{\n id=\'"

    .line 122
    .line 123
    const-string v9, "\', \n type=\'"

    .line 124
    .line 125
    invoke-static {v8, v6, v5, v9, v7}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    const-string v5, "\', \n rawId="

    .line 129
    .line 130
    const-string v6, ", \n registerResponse="

    .line 131
    .line 132
    invoke-static {v8, v5, v0, v6, v1}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    const-string v0, ", \n signResponse="

    .line 136
    .line 137
    const-string v1, ", \n errorResponse="

    .line 138
    .line 139
    invoke-static {v8, v0, v2, v1, v3}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    const-string v0, ", \n extensionsClientOutputs="

    .line 143
    .line 144
    const-string v1, ", \n authenticatorAttachment=\'"

    .line 145
    .line 146
    invoke-static {v8, v0, v4, v1, p0}, Lj01;->r(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    const-string p0, "\'}"

    .line 150
    .line 151
    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object p0

    .line 158
    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    invoke-static {}, Lit1;->a()Z

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    iget-object v4, v0, Ldm0;->k:Llq1;

    .line 12
    .line 13
    iget-object v5, v0, Ldm0;->o:Lga;

    .line 14
    .line 15
    iget-object v7, v0, Ldm0;->l:Lja;

    .line 16
    .line 17
    iget-object v8, v0, Ldm0;->m:Lia;

    .line 18
    .line 19
    iget-object v9, v0, Ldm0;->c:Ljava/lang/String;

    .line 20
    .line 21
    iget-object v10, v0, Ldm0;->j:Ljava/lang/String;

    .line 22
    .line 23
    iget-object v11, v0, Ldm0;->p:Ljava/lang/String;

    .line 24
    .line 25
    iget-object v12, v0, Ldm0;->n:Lka;

    .line 26
    .line 27
    const/4 v13, 0x1

    .line 28
    if-eqz v3, :cond_b

    .line 29
    .line 30
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    .line 31
    .line 32
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 33
    .line 34
    .line 35
    if-eqz v4, :cond_0

    .line 36
    .line 37
    invoke-virtual {v4}, Lmq1;->m()[B

    .line 38
    .line 39
    .line 40
    move-result-object v14

    .line 41
    array-length v14, v14

    .line 42
    if-lez v14, :cond_0

    .line 43
    .line 44
    const-string v14, "rawId"

    .line 45
    .line 46
    invoke-virtual {v4}, Lmq1;->m()[B

    .line 47
    .line 48
    .line 49
    move-result-object v15

    .line 50
    const/16 v6, 0xb

    .line 51
    .line 52
    invoke-static {v15, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v6

    .line 56
    invoke-virtual {v3, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 57
    .line 58
    .line 59
    :cond_0
    if-eqz v11, :cond_1

    .line 60
    .line 61
    const-string v6, "authenticatorAttachment"

    .line 62
    .line 63
    invoke-virtual {v3, v6, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 64
    .line 65
    .line 66
    :cond_1
    if-eqz v10, :cond_2

    .line 67
    .line 68
    if-nez v12, :cond_2

    .line 69
    .line 70
    const-string v6, "type"

    .line 71
    .line 72
    invoke-virtual {v3, v6, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 73
    .line 74
    .line 75
    :cond_2
    if-eqz v9, :cond_3

    .line 76
    .line 77
    const-string v6, "id"

    .line 78
    .line 79
    invoke-virtual {v3, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 80
    .line 81
    .line 82
    :cond_3
    const-string v6, "response"

    .line 83
    .line 84
    if-eqz v8, :cond_4

    .line 85
    .line 86
    invoke-virtual {v8}, Lia;->a()Lorg/json/JSONObject;

    .line 87
    .line 88
    .line 89
    move-result-object v14

    .line 90
    :goto_0
    move/from16 v16, v13

    .line 91
    .line 92
    goto :goto_2

    .line 93
    :cond_4
    if-eqz v7, :cond_5

    .line 94
    .line 95
    invoke-virtual {v7}, Lja;->a()Lorg/json/JSONObject;

    .line 96
    .line 97
    .line 98
    move-result-object v14
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 99
    goto :goto_0

    .line 100
    :cond_5
    if-eqz v12, :cond_7

    .line 101
    .line 102
    :try_start_1
    new-instance v6, Lorg/json/JSONObject;

    .line 103
    .line 104
    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 105
    .line 106
    .line 107
    const-string v15, "code"

    .line 108
    .line 109
    iget-object v14, v12, Lka;->c:Lct;

    .line 110
    .line 111
    iget v14, v14, Lct;->c:I

    .line 112
    .line 113
    invoke-virtual {v6, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 114
    .line 115
    .line 116
    iget-object v14, v12, Lka;->j:Ljava/lang/String;

    .line 117
    .line 118
    if-eqz v14, :cond_6

    .line 119
    .line 120
    const-string v15, "message"

    .line 121
    .line 122
    invoke-virtual {v6, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 123
    .line 124
    .line 125
    :cond_6
    :try_start_2
    const-string v14, "error"

    .line 126
    .line 127
    move-object/from16 v16, v14

    .line 128
    .line 129
    move-object v14, v6

    .line 130
    move-object/from16 v6, v16

    .line 131
    .line 132
    :goto_1
    const/16 v16, 0x0

    .line 133
    .line 134
    goto :goto_2

    .line 135
    :catch_0
    move-exception v0

    .line 136
    new-instance v1, Ljava/lang/RuntimeException;

    .line 137
    .line 138
    const-string v2, "Error encoding AuthenticatorErrorResponse to JSON object"

    .line 139
    .line 140
    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 141
    .line 142
    .line 143
    throw v1

    .line 144
    :cond_7
    const/4 v14, 0x0

    .line 145
    goto :goto_1

    .line 146
    :goto_2
    if-eqz v14, :cond_8

    .line 147
    .line 148
    invoke-virtual {v3, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 149
    .line 150
    .line 151
    :cond_8
    const-string v6, "clientExtensionResults"

    .line 152
    .line 153
    if-eqz v5, :cond_9

    .line 154
    .line 155
    :try_start_3
    invoke-virtual {v5}, Lga;->a()Lorg/json/JSONObject;

    .line 156
    .line 157
    .line 158
    move-result-object v14

    .line 159
    invoke-virtual {v3, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 160
    .line 161
    .line 162
    goto :goto_3

    .line 163
    :cond_9
    if-eqz v16, :cond_a

    .line 164
    .line 165
    new-instance v14, Lorg/json/JSONObject;

    .line 166
    .line 167
    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 168
    .line 169
    .line 170
    invoke-virtual {v3, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1

    .line 171
    .line 172
    .line 173
    :cond_a
    :goto_3
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v3

    .line 177
    iput-object v3, v0, Ldm0;->q:Ljava/lang/String;

    .line 178
    .line 179
    goto :goto_4

    .line 180
    :catch_1
    move-exception v0

    .line 181
    const-string v1, "Error encoding PublicKeyCredential to JSON object"

    .line 182
    .line 183
    invoke-static {v1, v0}, Ls31;->g(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 184
    .line 185
    .line 186
    return-void

    .line 187
    :cond_b
    :goto_4
    const/16 v3, 0x4f45

    .line 188
    .line 189
    invoke-static {v1, v3}, Lnb2;->k(Landroid/os/Parcel;I)I

    .line 190
    .line 191
    .line 192
    move-result v3

    .line 193
    invoke-static {v1, v13, v9}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 194
    .line 195
    .line 196
    const/4 v6, 0x2

    .line 197
    invoke-static {v1, v6, v10}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 198
    .line 199
    .line 200
    if-nez v4, :cond_c

    .line 201
    .line 202
    const/4 v4, 0x0

    .line 203
    goto :goto_5

    .line 204
    :cond_c
    invoke-virtual {v4}, Lmq1;->m()[B

    .line 205
    .line 206
    .line 207
    move-result-object v4

    .line 208
    :goto_5
    const/4 v6, 0x3

    .line 209
    invoke-static {v1, v6, v4}, Lnb2;->b(Landroid/os/Parcel;I[B)V

    .line 210
    .line 211
    .line 212
    const/4 v4, 0x4

    .line 213
    invoke-static {v1, v4, v7, v2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 214
    .line 215
    .line 216
    const/4 v4, 0x5

    .line 217
    invoke-static {v1, v4, v8, v2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 218
    .line 219
    .line 220
    const/4 v4, 0x6

    .line 221
    invoke-static {v1, v4, v12, v2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 222
    .line 223
    .line 224
    const/4 v4, 0x7

    .line 225
    invoke-static {v1, v4, v5, v2}, Lnb2;->f(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 226
    .line 227
    .line 228
    const/16 v2, 0x8

    .line 229
    .line 230
    invoke-static {v1, v2, v11}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 231
    .line 232
    .line 233
    const/16 v2, 0x9

    .line 234
    .line 235
    iget-object v4, v0, Ldm0;->q:Ljava/lang/String;

    .line 236
    .line 237
    invoke-static {v1, v2, v4}, Lnb2;->g(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 238
    .line 239
    .line 240
    invoke-static {v1, v3}, Lnb2;->l(Landroid/os/Parcel;I)V

    .line 241
    .line 242
    .line 243
    const/4 v1, 0x0

    .line 244
    iput-object v1, v0, Ldm0;->q:Ljava/lang/String;

    .line 245
    .line 246
    return-void
.end method
