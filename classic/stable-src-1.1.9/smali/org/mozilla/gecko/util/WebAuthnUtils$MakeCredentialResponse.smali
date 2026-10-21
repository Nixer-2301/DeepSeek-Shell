.class public Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final attestationObject:[B

.field public final authenticatorAttachment:Ljava/lang/String;

.field public final clientDataJson:[B

.field public final credProps:Ljava/lang/Boolean;

.field public final keyHandle:[B

.field public final largeBlobSupported:Ljava/lang/Boolean;

.field public final prfEnabled:Ljava/lang/Boolean;

.field public final prfFirst:[B

.field public final prfSecond:[B

.field public final transports:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->a:[B

    .line 5
    .line 6
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->clientDataJson:[B

    .line 7
    .line 8
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->b:[B

    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->keyHandle:[B

    .line 11
    .line 12
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->c:[B

    .line 13
    .line 14
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->attestationObject:[B

    .line 15
    .line 16
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->d:[Ljava/lang/String;

    .line 17
    .line 18
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->transports:[Ljava/lang/String;

    .line 19
    .line 20
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->e:Ljava/lang/String;

    .line 21
    .line 22
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 23
    .line 24
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->f:Ljava/lang/Boolean;

    .line 25
    .line 26
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->credProps:Ljava/lang/Boolean;

    .line 27
    .line 28
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->g:Ljava/lang/Boolean;

    .line 29
    .line 30
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfEnabled:Ljava/lang/Boolean;

    .line 31
    .line 32
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->h:[B

    .line 33
    .line 34
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfFirst:[B

    .line 35
    .line 36
    iget-object v0, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->i:[B

    .line 37
    .line 38
    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfSecond:[B

    .line 39
    .line 40
    iget-object p1, p1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->j:Ljava/lang/Boolean;

    .line 41
    .line 42
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->largeBlobSupported:Ljava/lang/Boolean;

    .line 43
    .line 44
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
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->clientDataJson:[B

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
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->keyHandle:[B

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
    const-string v1, ", attestationObject="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->attestationObject:[B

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
    const-string v1, ", transports="

    .line 48
    .line 49
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const-string v1, ", "

    .line 53
    .line 54
    iget-object v3, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->transports:[Ljava/lang/String;

    .line 55
    .line 56
    invoke-static {v1, v3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 64
    .line 65
    if-eqz v1, :cond_0

    .line 66
    .line 67
    const-string v1, ", authenticatorAttachment="

    .line 68
    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 73
    .line 74
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->credProps:Ljava/lang/Boolean;

    .line 78
    .line 79
    if-eqz v1, :cond_1

    .line 80
    .line 81
    const-string v1, ", credProps="

    .line 82
    .line 83
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->credProps:Ljava/lang/Boolean;

    .line 87
    .line 88
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 89
    .line 90
    .line 91
    move-result v1

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfEnabled:Ljava/lang/Boolean;

    .line 96
    .line 97
    if-eqz v1, :cond_2

    .line 98
    .line 99
    const-string v1, ", prfEnabled="

    .line 100
    .line 101
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfEnabled:Ljava/lang/Boolean;

    .line 105
    .line 106
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 107
    .line 108
    .line 109
    move-result v1

    .line 110
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    :cond_2
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfFirst:[B

    .line 114
    .line 115
    if-eqz v1, :cond_3

    .line 116
    .line 117
    const-string v1, ", prfFirst="

    .line 118
    .line 119
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfFirst:[B

    .line 123
    .line 124
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    :cond_3
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfSecond:[B

    .line 132
    .line 133
    if-eqz v1, :cond_4

    .line 134
    .line 135
    const-string v1, ", prfSecond="

    .line 136
    .line 137
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    .line 139
    .line 140
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfSecond:[B

    .line 141
    .line 142
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v1

    .line 146
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    :cond_4
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->largeBlobSupported:Ljava/lang/Boolean;

    .line 150
    .line 151
    if-eqz v1, :cond_5

    .line 152
    .line 153
    const-string v1, ", largeBlobSupported="

    .line 154
    .line 155
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->largeBlobSupported:Ljava/lang/Boolean;

    .line 159
    .line 160
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 161
    .line 162
    .line 163
    move-result p0

    .line 164
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    :cond_5
    const-string p0, "}"

    .line 168
    .line 169
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object p0

    .line 176
    return-object p0
.end method
