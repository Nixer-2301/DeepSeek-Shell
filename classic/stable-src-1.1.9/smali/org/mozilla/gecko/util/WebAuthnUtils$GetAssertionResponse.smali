.class public Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final authData:[B

.field public final authenticatorAttachment:Ljava/lang/String;

.field public final clientDataJson:[B

.field public final keyHandle:[B

.field public final largeBlobBlob:[B

.field public final largeBlobWritten:Ljava/lang/Boolean;

.field public final prfFirst:[B

.field public final prfSecond:[B

.field public final signature:[B

.field public final userHandle:[B


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->a:[B

    .line 5
    .line 6
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->clientDataJson:[B

    .line 7
    .line 8
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->b:[B

    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->keyHandle:[B

    .line 11
    .line 12
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->c:[B

    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authData:[B

    .line 15
    .line 16
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->d:[B

    .line 17
    .line 18
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->signature:[B

    .line 19
    .line 20
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->e:[B

    .line 21
    .line 22
    if-nez v0, :cond_0

    .line 23
    .line 24
    const/4 v0, 0x0

    .line 25
    new-array v0, v0, [B

    .line 26
    .line 27
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    .line 31
    .line 32
    :goto_0
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->f:Ljava/lang/String;

    .line 33
    .line 34
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 35
    .line 36
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->g:[B

    .line 37
    .line 38
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfFirst:[B

    .line 39
    .line 40
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->h:[B

    .line 41
    .line 42
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfSecond:[B

    .line 43
    .line 44
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->i:[B

    .line 45
    .line 46
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobBlob:[B

    .line 47
    .line 48
    iget-object p1, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->j:Ljava/lang/Boolean;

    .line 49
    .line 50
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobWritten:Ljava/lang/Boolean;

    .line 51
    .line 52
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "{clientDataJson="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->clientDataJson:[B

    .line 9
    .line 10
    const/16 v2, 0xb

    .line 11
    .line 12
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string v1, ", keyHandle="

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->keyHandle:[B

    .line 25
    .line 26
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, ", authData="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authData:[B

    .line 39
    .line 40
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    const-string v1, ", signature="

    .line 48
    .line 49
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->signature:[B

    .line 53
    .line 54
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    const-string v1, ", userHandle="

    .line 62
    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    .line 67
    .line 68
    array-length v3, v1

    .line 69
    if-lez v3, :cond_0

    .line 70
    .line 71
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    goto :goto_0

    .line 76
    :cond_0
    const-string v1, "(empty)"

    .line 77
    .line 78
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    const-string v1, ", authenticatorAttachment="

    .line 82
    .line 83
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 87
    .line 88
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfFirst:[B

    .line 92
    .line 93
    if-eqz v1, :cond_1

    .line 94
    .line 95
    const-string v1, ", prfFirst="

    .line 96
    .line 97
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfFirst:[B

    .line 101
    .line 102
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfSecond:[B

    .line 110
    .line 111
    if-eqz v1, :cond_2

    .line 112
    .line 113
    const-string v1, ", prfSecond="

    .line 114
    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->prfSecond:[B

    .line 119
    .line 120
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    :cond_2
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobBlob:[B

    .line 128
    .line 129
    if-eqz v1, :cond_3

    .line 130
    .line 131
    const-string v1, ", largeBlobBlob="

    .line 132
    .line 133
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobBlob:[B

    .line 137
    .line 138
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    :cond_3
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobWritten:Ljava/lang/Boolean;

    .line 146
    .line 147
    if-eqz v1, :cond_4

    .line 148
    .line 149
    const-string v1, ", largeBlobWritten="

    .line 150
    .line 151
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->largeBlobWritten:Ljava/lang/Boolean;

    .line 155
    .line 156
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 157
    .line 158
    .line 159
    move-result p0

    .line 160
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    :cond_4
    const-string p0, "}"

    .line 164
    .line 165
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object p0

    .line 172
    return-object p0
.end method
