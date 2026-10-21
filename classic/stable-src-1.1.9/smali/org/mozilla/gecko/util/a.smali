.class public abstract Lorg/mozilla/gecko/util/a;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# direct methods
.method public static a(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
    .locals 11

    .line 1
    const-string v0, "written"

    .line 2
    .line 3
    const-string v1, "blob"

    .line 4
    .line 5
    const-string v2, "second"

    .line 6
    .line 7
    const-string v3, "first"

    .line 8
    .line 9
    const-string v4, "results"

    .line 10
    .line 11
    new-instance v5, Lorg/json/JSONObject;

    .line 12
    .line 13
    invoke-direct {v5, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string p0, "response"

    .line 17
    .line 18
    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    new-instance v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    .line 23
    .line 24
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 25
    .line 26
    .line 27
    const/16 v7, 0x8

    .line 28
    .line 29
    :try_start_0
    const-string v8, "userHandle"

    .line 30
    .line 31
    invoke-virtual {p0, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v8

    .line 35
    invoke-static {v8, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 36
    .line 37
    .line 38
    move-result-object v8

    .line 39
    iput-object v8, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->e:[B
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    .line 41
    :catch_0
    :try_start_1
    const-string v8, "clientExtensionResults"

    .line 42
    .line 43
    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 44
    .line 45
    .line 46
    move-result-object v8
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2

    .line 47
    :try_start_2
    const-string v9, "prf"

    .line 48
    .line 49
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 50
    .line 51
    .line 52
    move-result-object v9

    .line 53
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 54
    .line 55
    .line 56
    move-result v10

    .line 57
    if-eqz v10, :cond_1

    .line 58
    .line 59
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 64
    .line 65
    .line 66
    move-result v9

    .line 67
    if-eqz v9, :cond_0

    .line 68
    .line 69
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    invoke-static {v3, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    iput-object v3, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->g:[B

    .line 78
    .line 79
    :cond_0
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 80
    .line 81
    .line 82
    move-result v3

    .line 83
    if-eqz v3, :cond_1

    .line 84
    .line 85
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v2

    .line 89
    invoke-static {v2, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    iput-object v2, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->h:[B
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 94
    .line 95
    :catch_1
    :cond_1
    :try_start_3
    const-string v2, "largeBlob"

    .line 96
    .line 97
    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 102
    .line 103
    .line 104
    move-result v3

    .line 105
    if-eqz v3, :cond_2

    .line 106
    .line 107
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v1

    .line 111
    invoke-static {v1, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    iput-object v1, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->i:[B

    .line 116
    .line 117
    :cond_2
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 118
    .line 119
    .line 120
    move-result v1

    .line 121
    if-eqz v1, :cond_3

    .line 122
    .line 123
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 124
    .line 125
    .line 126
    move-result v0

    .line 127
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    iput-object v0, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->j:Ljava/lang/Boolean;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    .line 132
    .line 133
    :catch_2
    :cond_3
    const-string v0, "rawId"

    .line 134
    .line 135
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    invoke-static {v0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    iput-object v0, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->b:[B

    .line 144
    .line 145
    const-string v0, "authenticatorData"

    .line 146
    .line 147
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    invoke-static {v0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    iput-object v0, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->c:[B

    .line 156
    .line 157
    const-string v0, "signature"

    .line 158
    .line 159
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object p0

    .line 163
    invoke-static {p0, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    iput-object p0, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->d:[B

    .line 168
    .line 169
    const-string p0, "authenticatorAttachment"

    .line 170
    .line 171
    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 172
    .line 173
    .line 174
    move-result v0

    .line 175
    if-eqz v0, :cond_4

    .line 176
    .line 177
    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object p0

    .line 181
    iput-object p0, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->f:Ljava/lang/String;

    .line 182
    .line 183
    :cond_4
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    .line 184
    .line 185
    invoke-direct {p0, v6}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;-><init>(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)V

    .line 186
    .line 187
    .line 188
    return-object p0
.end method

.method public static b(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
    .locals 12

    .line 1
    const-string v0, "supported"

    .line 2
    .line 3
    const-string v1, "second"

    .line 4
    .line 5
    const-string v2, "first"

    .line 6
    .line 7
    const-string v3, "results"

    .line 8
    .line 9
    const-string v4, "enabled"

    .line 10
    .line 11
    new-instance v5, Lorg/json/JSONObject;

    .line 12
    .line 13
    invoke-direct {v5, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string p0, "response"

    .line 17
    .line 18
    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    const-string v6, "transports"

    .line 23
    .line 24
    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    .line 29
    .line 30
    .line 31
    move-result v7

    .line 32
    new-array v7, v7, [Ljava/lang/String;

    .line 33
    .line 34
    const/4 v8, 0x0

    .line 35
    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    .line 36
    .line 37
    .line 38
    move-result v9

    .line 39
    if-ge v8, v9, :cond_0

    .line 40
    .line 41
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v9

    .line 45
    aput-object v9, v7, v8

    .line 46
    .line 47
    add-int/lit8 v8, v8, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_0
    new-instance v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    .line 51
    .line 52
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 53
    .line 54
    .line 55
    const/16 v8, 0x8

    .line 56
    .line 57
    :try_start_0
    const-string v9, "clientExtensionResults"

    .line 58
    .line 59
    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 60
    .line 61
    .line 62
    move-result-object v9
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    .line 63
    :try_start_1
    const-string v10, "credProps"

    .line 64
    .line 65
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 66
    .line 67
    .line 68
    move-result-object v10

    .line 69
    const-string v11, "rk"

    .line 70
    .line 71
    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 72
    .line 73
    .line 74
    move-result v10

    .line 75
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 76
    .line 77
    .line 78
    move-result-object v10

    .line 79
    iput-object v10, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->f:Ljava/lang/Boolean;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 80
    .line 81
    :catch_0
    :try_start_2
    const-string v10, "prf"

    .line 82
    .line 83
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 84
    .line 85
    .line 86
    move-result-object v10

    .line 87
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 88
    .line 89
    .line 90
    move-result v11

    .line 91
    if-eqz v11, :cond_1

    .line 92
    .line 93
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 94
    .line 95
    .line 96
    move-result v4

    .line 97
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 98
    .line 99
    .line 100
    move-result-object v4

    .line 101
    iput-object v4, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->g:Ljava/lang/Boolean;

    .line 102
    .line 103
    :cond_1
    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 104
    .line 105
    .line 106
    move-result v4

    .line 107
    if-eqz v4, :cond_3

    .line 108
    .line 109
    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 110
    .line 111
    .line 112
    move-result-object v3

    .line 113
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 114
    .line 115
    .line 116
    move-result v4

    .line 117
    if-eqz v4, :cond_2

    .line 118
    .line 119
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v2

    .line 123
    invoke-static {v2, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 124
    .line 125
    .line 126
    move-result-object v2

    .line 127
    iput-object v2, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->h:[B

    .line 128
    .line 129
    :cond_2
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 130
    .line 131
    .line 132
    move-result v2

    .line 133
    if-eqz v2, :cond_3

    .line 134
    .line 135
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v1

    .line 139
    invoke-static {v1, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 140
    .line 141
    .line 142
    move-result-object v1

    .line 143
    iput-object v1, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->i:[B
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 144
    .line 145
    :catch_1
    :cond_3
    :try_start_3
    const-string v1, "largeBlob"

    .line 146
    .line 147
    invoke-virtual {v9, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 148
    .line 149
    .line 150
    move-result-object v1

    .line 151
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 152
    .line 153
    .line 154
    move-result v2

    .line 155
    if-eqz v2, :cond_4

    .line 156
    .line 157
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 158
    .line 159
    .line 160
    move-result v0

    .line 161
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    iput-object v0, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->j:Ljava/lang/Boolean;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    .line 166
    .line 167
    :catch_2
    :cond_4
    const-string v0, "rawId"

    .line 168
    .line 169
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    invoke-static {v0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 174
    .line 175
    .line 176
    move-result-object v0

    .line 177
    iput-object v0, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->b:[B

    .line 178
    .line 179
    const-string v0, "attestationObject"

    .line 180
    .line 181
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object p0

    .line 185
    invoke-static {p0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 186
    .line 187
    .line 188
    move-result-object p0

    .line 189
    iput-object p0, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->c:[B

    .line 190
    .line 191
    iput-object v7, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->d:[Ljava/lang/String;

    .line 192
    .line 193
    const-string p0, "authenticatorAttachment"

    .line 194
    .line 195
    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 196
    .line 197
    .line 198
    move-result v0

    .line 199
    if-eqz v0, :cond_5

    .line 200
    .line 201
    invoke-virtual {v5, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object p0

    .line 205
    iput-object p0, v6, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->e:Ljava/lang/String;

    .line 206
    .line 207
    :cond_5
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    .line 208
    .line 209
    invoke-direct {p0, v6}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;-><init>(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)V

    .line 210
    .line 211
    .line 212
    return-object p0
.end method

.method public static c(B)Ljava/util/ArrayList;
    .locals 3

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    and-int/lit8 v1, p0, 0x1

    .line 7
    .line 8
    const/4 v2, 0x1

    .line 9
    if-ne v1, v2, :cond_0

    .line 10
    .line 11
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->l:Lcom/google/android/gms/fido/common/Transport;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    :cond_0
    and-int/lit8 v1, p0, 0x2

    .line 17
    .line 18
    const/4 v2, 0x2

    .line 19
    if-ne v1, v2, :cond_1

    .line 20
    .line 21
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->k:Lcom/google/android/gms/fido/common/Transport;

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    :cond_1
    and-int/lit8 v1, p0, 0x4

    .line 27
    .line 28
    const/4 v2, 0x4

    .line 29
    if-ne v1, v2, :cond_2

    .line 30
    .line 31
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->j:Lcom/google/android/gms/fido/common/Transport;

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    :cond_2
    and-int/lit8 v1, p0, 0x8

    .line 37
    .line 38
    const/16 v2, 0x8

    .line 39
    .line 40
    if-ne v1, v2, :cond_3

    .line 41
    .line 42
    sget-object v1, Lcom/google/android/gms/fido/common/Transport;->m:Lcom/google/android/gms/fido/common/Transport;

    .line 43
    .line 44
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    :cond_3
    const/16 v1, 0x10

    .line 48
    .line 49
    and-int/2addr p0, v1

    .line 50
    if-ne p0, v1, :cond_4

    .line 51
    .line 52
    sget-object p0, Lcom/google/android/gms/fido/common/Transport;->n:Lcom/google/android/gms/fido/common/Transport;

    .line 53
    .line 54
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    :cond_4
    return-object v0
.end method
