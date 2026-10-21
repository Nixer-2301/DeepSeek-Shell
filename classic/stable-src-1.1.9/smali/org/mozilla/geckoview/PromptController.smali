.class Lorg/mozilla/geckoview/PromptController;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/PromptController$PromptStorage;,
        Lorg/mozilla/geckoview/PromptController$PromptHandlers;,
        Lorg/mozilla/geckoview/PromptController$PromptHandler;,
        Lorg/mozilla/geckoview/PromptController$AlertHandler;,
        Lorg/mozilla/geckoview/PromptController$BeforeUnloadHandler;,
        Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;,
        Lorg/mozilla/geckoview/PromptController$ButtonHandler;,
        Lorg/mozilla/geckoview/PromptController$TextHandler;,
        Lorg/mozilla/geckoview/PromptController$AuthHandler;,
        Lorg/mozilla/geckoview/PromptController$CertificateHandler;,
        Lorg/mozilla/geckoview/PromptController$ChoiceHandler;,
        Lorg/mozilla/geckoview/PromptController$ColorHandler;,
        Lorg/mozilla/geckoview/PromptController$DateTimeHandler;,
        Lorg/mozilla/geckoview/PromptController$FileHandler;,
        Lorg/mozilla/geckoview/PromptController$FolderUploadHandler;,
        Lorg/mozilla/geckoview/PromptController$PopupHandler;,
        Lorg/mozilla/geckoview/PromptController$RedirectHandler;,
        Lorg/mozilla/geckoview/PromptController$RepostHandler;,
        Lorg/mozilla/geckoview/PromptController$ShareHandler;,
        Lorg/mozilla/geckoview/PromptController$LoginSaveHandler;,
        Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;,
        Lorg/mozilla/geckoview/PromptController$AddressSaveHandler;,
        Lorg/mozilla/geckoview/PromptController$LoginSelectHandler;,
        Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;,
        Lorg/mozilla/geckoview/PromptController$IdentityCredentialShowPrivacyPolicyHandler;,
        Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectAccountHandler;,
        Lorg/mozilla/geckoview/PromptController$CreditCardSelectHandler;,
        Lorg/mozilla/geckoview/PromptController$AddressSelectHandler;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "Prompts"

.field private static final sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;


# instance fields
.field final mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    .line 8
    .line 9
    new-instance v2, Lorg/mozilla/geckoview/PromptController$AlertHandler;

    .line 10
    .line 11
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$AlertHandler;-><init>(I)V

    .line 12
    .line 13
    .line 14
    const-string v3, "alert"

    .line 15
    .line 16
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    new-instance v2, Lorg/mozilla/geckoview/PromptController$BeforeUnloadHandler;

    .line 20
    .line 21
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$BeforeUnloadHandler;-><init>(I)V

    .line 22
    .line 23
    .line 24
    const-string v3, "beforeUnload"

    .line 25
    .line 26
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    new-instance v2, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;

    .line 30
    .line 31
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;-><init>(I)V

    .line 32
    .line 33
    .line 34
    const-string v3, "webauthn-related-origin"

    .line 35
    .line 36
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    new-instance v2, Lorg/mozilla/geckoview/PromptController$ButtonHandler;

    .line 40
    .line 41
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$ButtonHandler;-><init>(I)V

    .line 42
    .line 43
    .line 44
    const-string v3, "button"

    .line 45
    .line 46
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    new-instance v2, Lorg/mozilla/geckoview/PromptController$TextHandler;

    .line 50
    .line 51
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$TextHandler;-><init>(I)V

    .line 52
    .line 53
    .line 54
    const-string v3, "text"

    .line 55
    .line 56
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    new-instance v2, Lorg/mozilla/geckoview/PromptController$AuthHandler;

    .line 60
    .line 61
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$AuthHandler;-><init>(I)V

    .line 62
    .line 63
    .line 64
    const-string v3, "auth"

    .line 65
    .line 66
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    new-instance v2, Lorg/mozilla/geckoview/PromptController$CertificateHandler;

    .line 70
    .line 71
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$CertificateHandler;-><init>(I)V

    .line 72
    .line 73
    .line 74
    const-string v3, "certificate"

    .line 75
    .line 76
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    new-instance v2, Lorg/mozilla/geckoview/PromptController$ChoiceHandler;

    .line 80
    .line 81
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$ChoiceHandler;-><init>(I)V

    .line 82
    .line 83
    .line 84
    const-string v3, "choice"

    .line 85
    .line 86
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    new-instance v2, Lorg/mozilla/geckoview/PromptController$ColorHandler;

    .line 90
    .line 91
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$ColorHandler;-><init>(I)V

    .line 92
    .line 93
    .line 94
    const-string v3, "color"

    .line 95
    .line 96
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    new-instance v2, Lorg/mozilla/geckoview/PromptController$DateTimeHandler;

    .line 100
    .line 101
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$DateTimeHandler;-><init>(I)V

    .line 102
    .line 103
    .line 104
    const-string v3, "datetime"

    .line 105
    .line 106
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    new-instance v2, Lorg/mozilla/geckoview/PromptController$FileHandler;

    .line 110
    .line 111
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$FileHandler;-><init>(I)V

    .line 112
    .line 113
    .line 114
    const-string v3, "file"

    .line 115
    .line 116
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    new-instance v2, Lorg/mozilla/geckoview/PromptController$FolderUploadHandler;

    .line 120
    .line 121
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$FolderUploadHandler;-><init>(I)V

    .line 122
    .line 123
    .line 124
    const-string v3, "folderUpload"

    .line 125
    .line 126
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    new-instance v2, Lorg/mozilla/geckoview/PromptController$PopupHandler;

    .line 130
    .line 131
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$PopupHandler;-><init>(I)V

    .line 132
    .line 133
    .line 134
    const-string v3, "popup"

    .line 135
    .line 136
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    new-instance v2, Lorg/mozilla/geckoview/PromptController$RedirectHandler;

    .line 140
    .line 141
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$RedirectHandler;-><init>(I)V

    .line 142
    .line 143
    .line 144
    const-string v3, "redirect"

    .line 145
    .line 146
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    new-instance v2, Lorg/mozilla/geckoview/PromptController$RepostHandler;

    .line 150
    .line 151
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$RepostHandler;-><init>(I)V

    .line 152
    .line 153
    .line 154
    const-string v3, "repost"

    .line 155
    .line 156
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    new-instance v2, Lorg/mozilla/geckoview/PromptController$ShareHandler;

    .line 160
    .line 161
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$ShareHandler;-><init>(I)V

    .line 162
    .line 163
    .line 164
    const-string v3, "share"

    .line 165
    .line 166
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 167
    .line 168
    .line 169
    new-instance v2, Lorg/mozilla/geckoview/PromptController$LoginSaveHandler;

    .line 170
    .line 171
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$LoginSaveHandler;-><init>(I)V

    .line 172
    .line 173
    .line 174
    const-string v3, "Autocomplete:Save:Login"

    .line 175
    .line 176
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 177
    .line 178
    .line 179
    new-instance v2, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;

    .line 180
    .line 181
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;-><init>(I)V

    .line 182
    .line 183
    .line 184
    const-string v3, "Autocomplete:Save:CreditCard"

    .line 185
    .line 186
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    new-instance v2, Lorg/mozilla/geckoview/PromptController$AddressSaveHandler;

    .line 190
    .line 191
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$AddressSaveHandler;-><init>(I)V

    .line 192
    .line 193
    .line 194
    const-string v3, "Autocomplete:Save:Address"

    .line 195
    .line 196
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    new-instance v2, Lorg/mozilla/geckoview/PromptController$LoginSelectHandler;

    .line 200
    .line 201
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$LoginSelectHandler;-><init>(I)V

    .line 202
    .line 203
    .line 204
    const-string v3, "Autocomplete:Select:Login"

    .line 205
    .line 206
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 207
    .line 208
    .line 209
    new-instance v2, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;

    .line 210
    .line 211
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;-><init>(I)V

    .line 212
    .line 213
    .line 214
    const-string v3, "IdentityCredential:Select:Provider"

    .line 215
    .line 216
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 217
    .line 218
    .line 219
    new-instance v2, Lorg/mozilla/geckoview/PromptController$IdentityCredentialShowPrivacyPolicyHandler;

    .line 220
    .line 221
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$IdentityCredentialShowPrivacyPolicyHandler;-><init>(I)V

    .line 222
    .line 223
    .line 224
    const-string v3, "IdentityCredential:Show:Policy"

    .line 225
    .line 226
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    new-instance v2, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectAccountHandler;

    .line 230
    .line 231
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectAccountHandler;-><init>(I)V

    .line 232
    .line 233
    .line 234
    const-string v3, "IdentityCredential:Select:Account"

    .line 235
    .line 236
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 237
    .line 238
    .line 239
    new-instance v2, Lorg/mozilla/geckoview/PromptController$CreditCardSelectHandler;

    .line 240
    .line 241
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$CreditCardSelectHandler;-><init>(I)V

    .line 242
    .line 243
    .line 244
    const-string v3, "Autocomplete:Select:CreditCard"

    .line 245
    .line 246
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 247
    .line 248
    .line 249
    new-instance v2, Lorg/mozilla/geckoview/PromptController$AddressSelectHandler;

    .line 250
    .line 251
    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$AddressSelectHandler;-><init>(I)V

    .line 252
    .line 253
    .line 254
    const-string v1, "Autocomplete:Select:Address"

    .line 255
    .line 256
    invoke-virtual {v0, v2, v1}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 257
    .line 258
    .line 259
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lorg/mozilla/geckoview/PromptController$PromptStorage;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PromptController$PromptStorage;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    .line 11
    .line 12
    return-void
.end method

.method public static synthetic a(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/PromptController;->lambda$handleEvent$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lorg/mozilla/geckoview/PromptController;->lambda$handleEvent$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private getResponse(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;Lorg/mozilla/geckoview/PromptController$PromptHandler;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<PromptType:",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;",
            ">(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;",
            "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
            "TPromptType;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 1
    const-string v0, "Prompts"

    .line 2
    .line 3
    const-string v1, "Invalid prompt: "

    .line 4
    .line 5
    iget-object v2, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    .line 6
    .line 7
    invoke-interface {p4, p1, v2}, Lorg/mozilla/geckoview/PromptController$PromptHandler;->newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    :try_start_0
    new-instance p0, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->y()Lorg/json/JSONObject;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :catch_0
    move-exception p0

    .line 38
    const-string p1, "Invalid prompt, invalid data"

    .line 39
    .line 40
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 41
    .line 42
    .line 43
    :goto_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 44
    .line 45
    const-string p1, "Invalid prompt data."

    .line 46
    .line 47
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    return-object p0

    .line 55
    :cond_0
    iget-object p0, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    .line 56
    .line 57
    iget-object p1, v2, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    .line 58
    .line 59
    invoke-virtual {p0, p1, v2}, Lorg/mozilla/geckoview/PromptController$PromptStorage;->addPrompt(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 60
    .line 61
    .line 62
    invoke-interface {p4, v2, p2, p3}, Lorg/mozilla/geckoview/PromptController$PromptHandler;->callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    return-object p0
.end method

.method private static synthetic lambda$handleEvent$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V
    .locals 0

    .line 1
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;->dispatch(Lorg/mozilla/gecko/util/EventCallback;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic lambda$handleEvent$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    const-string p1, "Failed to get prompt response."

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public dismissPrompt(Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PromptController$PromptStorage;->dismiss(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public handleEvent(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "handleEvent "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "type"

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-virtual {p2, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v3, "Prompts"

    .line 23
    .line 24
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPromptDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    if-nez v0, :cond_0

    .line 32
    .line 33
    invoke-interface {p3, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_0
    invoke-virtual {p2, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    sget-object v3, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    .line 42
    .line 43
    invoke-virtual {v3, v1}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->handlerFor(Ljava/lang/String;)Lorg/mozilla/geckoview/PromptController$PromptHandler;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    if-nez v3, :cond_1

    .line 48
    .line 49
    new-instance p0, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    const-string p1, "Invalid type: "

    .line 52
    .line 53
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-interface {p3, p0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :cond_1
    invoke-direct {p0, p2, p1, v0, v3}, Lorg/mozilla/geckoview/PromptController;->getResponse(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;Lorg/mozilla/geckoview/PromptController$PromptHandler;)Lorg/mozilla/geckoview/GeckoResult;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    if-nez p0, :cond_2

    .line 72
    .line 73
    invoke-interface {p3, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    return-void

    .line 77
    :cond_2
    new-instance p1, Lorg/mozilla/geckoview/d;

    .line 78
    .line 79
    const/16 p2, 0x13

    .line 80
    .line 81
    invoke-direct {p1, p3, p2}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 82
    .line 83
    .line 84
    new-instance p2, Lorg/mozilla/geckoview/d;

    .line 85
    .line 86
    const/16 v0, 0x14

    .line 87
    .line 88
    invoke-direct {p2, p3, v0}, Lorg/mozilla/geckoview/d;-><init>(Lorg/mozilla/gecko/util/EventCallback;I)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 92
    .line 93
    .line 94
    return-void
.end method

.method public updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1
    const-string v0, "type"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    sget-object v1, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    .line 9
    .line 10
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->handlerFor(Ljava/lang/String;)Lorg/mozilla/geckoview/PromptController$PromptHandler;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    .line 18
    .line 19
    invoke-interface {v0, p1, v1}, Lorg/mozilla/geckoview/PromptController$PromptHandler;->newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    if-nez p1, :cond_1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    .line 27
    .line 28
    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PromptController$PromptStorage;->contains(Ljava/lang/String;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-nez v0, :cond_2

    .line 35
    .line 36
    :goto_0
    return-void

    .line 37
    :cond_2
    iget-object p0, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    .line 38
    .line 39
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/PromptController$PromptStorage;->update(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 40
    .line 41
    .line 42
    return-void
.end method
