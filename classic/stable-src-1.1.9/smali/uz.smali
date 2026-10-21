.class public final Luz;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final g:Ljava/nio/FloatBuffer;

.field public static final h:Ljava/nio/FloatBuffer;


# instance fields
.field public final a:Lk61;

.field public b:I

.field public c:Lvz;

.field public d:I

.field public e:I

.field public f:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    new-array v1, v0, [F

    .line 4
    .line 5
    fill-array-data v1, :array_0

    .line 6
    .line 7
    .line 8
    const/16 v2, 0x20

    .line 9
    .line 10
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    .line 11
    .line 12
    .line 13
    move-result-object v3

    .line 14
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    invoke-virtual {v3, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 26
    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    invoke-virtual {v3, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 30
    .line 31
    .line 32
    sput-object v3, Luz;->g:Ljava/nio/FloatBuffer;

    .line 33
    .line 34
    new-array v0, v0, [F

    .line 35
    .line 36
    fill-array-data v0, :array_1

    .line 37
    .line 38
    .line 39
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    invoke-virtual {v2, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v2, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 58
    .line 59
    .line 60
    sput-object v2, Luz;->h:Ljava/nio/FloatBuffer;

    .line 61
    .line 62
    return-void

    .line 63
    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Lk61;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Luz;->a:Lk61;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a([FII)V
    .locals 12

    .line 1
    iget v0, p0, Luz;->b:I

    .line 2
    .line 3
    invoke-static {p2, v0}, Lqt0;->a(II)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object v1, p0, Luz;->a:Lk61;

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    const/4 v3, 0x0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object p2, p0, Luz;->c:Lvz;

    .line 14
    .line 15
    goto/16 :goto_3

    .line 16
    .line 17
    :cond_0
    iput v3, p0, Luz;->b:I

    .line 18
    .line 19
    iget-object v0, p0, Luz;->c:Lvz;

    .line 20
    .line 21
    const/4 v4, 0x2

    .line 22
    const-string v5, "GlShader"

    .line 23
    .line 24
    if-eqz v0, :cond_2

    .line 25
    .line 26
    const-string v6, "Deleting shader."

    .line 27
    .line 28
    invoke-static {v4, v5, v6}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    iget v6, v0, Lvz;->c:I

    .line 32
    .line 33
    const/4 v7, -0x1

    .line 34
    if-eq v6, v7, :cond_1

    .line 35
    .line 36
    invoke-static {v6}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 37
    .line 38
    .line 39
    iput v7, v0, Lvz;->c:I

    .line 40
    .line 41
    :cond_1
    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Luz;->c:Lvz;

    .line 43
    .line 44
    :cond_2
    new-instance v0, Lvz;

    .line 45
    .line 46
    new-instance v6, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 49
    .line 50
    .line 51
    if-ne p2, v2, :cond_3

    .line 52
    .line 53
    const-string v7, "#extension GL_OES_EGL_image_external : require\n"

    .line 54
    .line 55
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    :cond_3
    const-string v7, "precision mediump float;\nvarying vec2 tc;\n"

    .line 59
    .line 60
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    const/4 v7, 0x3

    .line 64
    if-ne p2, v7, :cond_4

    .line 65
    .line 66
    const-string v8, "uniform sampler2D y_tex;\nuniform sampler2D u_tex;\nuniform sampler2D v_tex;\nvec4 sample(vec2 p) {\n  float y = texture2D(y_tex, p).r * 1.16438;\n  float u = texture2D(u_tex, p).r;\n  float v = texture2D(v_tex, p).r;\n  return vec4(y + 1.59603 * v - 0.874202,\n    y - 0.391762 * u - 0.812968 * v + 0.531668,\n    y + 2.01723 * u - 1.08563, 1);\n}\nuniform vec2 xUnit;\nuniform vec4 coeffs;\n\nvoid main() {\n  gl_FragColor.r = coeffs.a + dot(coeffs.rgb,\n      sample(tc - 1.5 * xUnit).rgb);\n  gl_FragColor.g = coeffs.a + dot(coeffs.rgb,\n      sample(tc - 0.5 * xUnit).rgb);\n  gl_FragColor.b = coeffs.a + dot(coeffs.rgb,\n      sample(tc + 0.5 * xUnit).rgb);\n  gl_FragColor.a = coeffs.a + dot(coeffs.rgb,\n      sample(tc + 1.5 * xUnit).rgb);\n}\n"

    .line 67
    .line 68
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_4
    if-ne p2, v2, :cond_5

    .line 73
    .line 74
    const-string v8, "samplerExternalOES"

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_5
    const-string v8, "sampler2D"

    .line 78
    .line 79
    :goto_0
    const-string v9, "uniform "

    .line 80
    .line 81
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    const-string v8, " tex;\n"

    .line 88
    .line 89
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    const-string v8, "sample("

    .line 93
    .line 94
    const-string v9, "texture2D(tex, "

    .line 95
    .line 96
    const-string v10, "uniform vec2 xUnit;\nuniform vec4 coeffs;\n\nvoid main() {\n  gl_FragColor.r = coeffs.a + dot(coeffs.rgb,\n      sample(tc - 1.5 * xUnit).rgb);\n  gl_FragColor.g = coeffs.a + dot(coeffs.rgb,\n      sample(tc - 0.5 * xUnit).rgb);\n  gl_FragColor.b = coeffs.a + dot(coeffs.rgb,\n      sample(tc + 0.5 * xUnit).rgb);\n  gl_FragColor.a = coeffs.a + dot(coeffs.rgb,\n      sample(tc + 1.5 * xUnit).rgb);\n}\n"

    .line 97
    .line 98
    invoke-virtual {v10, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v8

    .line 102
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    :goto_1
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v6

    .line 109
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 110
    .line 111
    .line 112
    const v8, 0x8b31

    .line 113
    .line 114
    .line 115
    const-string v9, "varying vec2 tc;\nattribute vec4 in_pos;\nattribute vec4 in_tc;\nuniform mat4 tex_mat;\nvoid main() {\n  gl_Position = in_pos;\n  tc = (tex_mat * in_tc).xy;\n}\n"

    .line 116
    .line 117
    invoke-static {v8, v9}, Lvz;->a(ILjava/lang/String;)I

    .line 118
    .line 119
    .line 120
    move-result v8

    .line 121
    const v9, 0x8b30

    .line 122
    .line 123
    .line 124
    invoke-static {v9, v6}, Lvz;->a(ILjava/lang/String;)I

    .line 125
    .line 126
    .line 127
    move-result v6

    .line 128
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    .line 129
    .line 130
    .line 131
    move-result v9

    .line 132
    iput v9, v0, Lvz;->c:I

    .line 133
    .line 134
    if-eqz v9, :cond_8

    .line 135
    .line 136
    invoke-static {v9, v8}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 137
    .line 138
    .line 139
    iget v9, v0, Lvz;->c:I

    .line 140
    .line 141
    invoke-static {v9, v6}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 142
    .line 143
    .line 144
    iget v9, v0, Lvz;->c:I

    .line 145
    .line 146
    invoke-static {v9}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 147
    .line 148
    .line 149
    filled-new-array {v3}, [I

    .line 150
    .line 151
    .line 152
    move-result-object v9

    .line 153
    iget v10, v0, Lvz;->c:I

    .line 154
    .line 155
    const v11, 0x8b82

    .line 156
    .line 157
    .line 158
    invoke-static {v10, v11, v9, v3}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 159
    .line 160
    .line 161
    aget v9, v9, v3

    .line 162
    .line 163
    if-ne v9, v2, :cond_7

    .line 164
    .line 165
    invoke-static {v8}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 166
    .line 167
    .line 168
    invoke-static {v6}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 169
    .line 170
    .line 171
    const-string v5, "Creating GlShader"

    .line 172
    .line 173
    invoke-static {v5}, Ll12;->a(Ljava/lang/String;)V

    .line 174
    .line 175
    .line 176
    iput p2, p0, Luz;->b:I

    .line 177
    .line 178
    iput-object v0, p0, Luz;->c:Lvz;

    .line 179
    .line 180
    invoke-virtual {v0}, Lvz;->f()V

    .line 181
    .line 182
    .line 183
    if-ne p2, v7, :cond_6

    .line 184
    .line 185
    const-string p2, "y_tex"

    .line 186
    .line 187
    invoke-virtual {v0, p2}, Lvz;->e(Ljava/lang/String;)I

    .line 188
    .line 189
    .line 190
    move-result p2

    .line 191
    invoke-static {p2, v3}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 192
    .line 193
    .line 194
    const-string p2, "u_tex"

    .line 195
    .line 196
    invoke-virtual {v0, p2}, Lvz;->e(Ljava/lang/String;)I

    .line 197
    .line 198
    .line 199
    move-result p2

    .line 200
    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 201
    .line 202
    .line 203
    const-string p2, "v_tex"

    .line 204
    .line 205
    invoke-virtual {v0, p2}, Lvz;->e(Ljava/lang/String;)I

    .line 206
    .line 207
    .line 208
    move-result p2

    .line 209
    invoke-static {p2, v4}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 210
    .line 211
    .line 212
    goto :goto_2

    .line 213
    :cond_6
    const-string p2, "tex"

    .line 214
    .line 215
    invoke-virtual {v0, p2}, Lvz;->e(Ljava/lang/String;)I

    .line 216
    .line 217
    .line 218
    move-result p2

    .line 219
    invoke-static {p2, v3}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 220
    .line 221
    .line 222
    :goto_2
    const-string p2, "Create shader"

    .line 223
    .line 224
    invoke-static {p2}, Ll12;->a(Ljava/lang/String;)V

    .line 225
    .line 226
    .line 227
    const-string p2, "xUnit"

    .line 228
    .line 229
    invoke-virtual {v0, p2}, Lvz;->e(Ljava/lang/String;)I

    .line 230
    .line 231
    .line 232
    move-result p2

    .line 233
    iput p2, v1, Lk61;->a:I

    .line 234
    .line 235
    const-string p2, "coeffs"

    .line 236
    .line 237
    invoke-virtual {v0, p2}, Lvz;->e(Ljava/lang/String;)I

    .line 238
    .line 239
    .line 240
    move-result p2

    .line 241
    iput p2, v1, Lk61;->b:I

    .line 242
    .line 243
    const-string p2, "tex_mat"

    .line 244
    .line 245
    invoke-virtual {v0, p2}, Lvz;->e(Ljava/lang/String;)I

    .line 246
    .line 247
    .line 248
    move-result p2

    .line 249
    iput p2, p0, Luz;->f:I

    .line 250
    .line 251
    const-string p2, "in_pos"

    .line 252
    .line 253
    invoke-virtual {v0, p2}, Lvz;->d(Ljava/lang/String;)I

    .line 254
    .line 255
    .line 256
    move-result p2

    .line 257
    iput p2, p0, Luz;->d:I

    .line 258
    .line 259
    const-string p2, "in_tc"

    .line 260
    .line 261
    invoke-virtual {v0, p2}, Lvz;->d(Ljava/lang/String;)I

    .line 262
    .line 263
    .line 264
    move-result p2

    .line 265
    iput p2, p0, Luz;->e:I

    .line 266
    .line 267
    move-object p2, v0

    .line 268
    :goto_3
    invoke-virtual {p2}, Lvz;->f()V

    .line 269
    .line 270
    .line 271
    iget p2, p0, Luz;->d:I

    .line 272
    .line 273
    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 274
    .line 275
    .line 276
    iget v4, p0, Luz;->d:I

    .line 277
    .line 278
    const/4 v8, 0x0

    .line 279
    sget-object v9, Luz;->g:Ljava/nio/FloatBuffer;

    .line 280
    .line 281
    const/4 v5, 0x2

    .line 282
    const/16 v6, 0x1406

    .line 283
    .line 284
    const/4 v7, 0x0

    .line 285
    invoke-static/range {v4 .. v9}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 286
    .line 287
    .line 288
    iget p2, p0, Luz;->e:I

    .line 289
    .line 290
    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 291
    .line 292
    .line 293
    iget v4, p0, Luz;->e:I

    .line 294
    .line 295
    sget-object v9, Luz;->h:Ljava/nio/FloatBuffer;

    .line 296
    .line 297
    invoke-static/range {v4 .. v9}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 298
    .line 299
    .line 300
    iget p0, p0, Luz;->f:I

    .line 301
    .line 302
    invoke-static {p0, v2, v3, p1, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 303
    .line 304
    .line 305
    iget p0, v1, Lk61;->b:I

    .line 306
    .line 307
    iget-object p2, v1, Lk61;->c:[F

    .line 308
    .line 309
    invoke-static {p0, v2, p2, v3}, Landroid/opengl/GLES20;->glUniform4fv(II[FI)V

    .line 310
    .line 311
    .line 312
    iget p0, v1, Lk61;->a:I

    .line 313
    .line 314
    iget p2, v1, Lk61;->d:F

    .line 315
    .line 316
    aget v0, p1, v3

    .line 317
    .line 318
    mul-float/2addr v0, p2

    .line 319
    int-to-float p3, p3

    .line 320
    div-float/2addr v0, p3

    .line 321
    aget p1, p1, v2

    .line 322
    .line 323
    mul-float/2addr p2, p1

    .line 324
    div-float/2addr p2, p3

    .line 325
    invoke-static {p0, v0, p2}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 326
    .line 327
    .line 328
    const-string p0, "Prepare shader"

    .line 329
    .line 330
    invoke-static {p0}, Ll12;->a(Ljava/lang/String;)V

    .line 331
    .line 332
    .line 333
    return-void

    .line 334
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    .line 335
    .line 336
    const-string p1, "Could not link program: "

    .line 337
    .line 338
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    iget p1, v0, Lvz;->c:I

    .line 342
    .line 343
    invoke-static {p1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    .line 344
    .line 345
    .line 346
    move-result-object p1

    .line 347
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 348
    .line 349
    .line 350
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 351
    .line 352
    .line 353
    move-result-object p0

    .line 354
    const/4 p1, 0x4

    .line 355
    invoke-static {p1, v5, p0}, Lorg/webrtc/Logging;->b(ILjava/lang/String;Ljava/lang/String;)V

    .line 356
    .line 357
    .line 358
    iget p0, v0, Lvz;->c:I

    .line 359
    .line 360
    invoke-static {p0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object p0

    .line 364
    invoke-static {p0}, Loy;->h(Ljava/lang/String;)V

    .line 365
    .line 366
    .line 367
    return-void

    .line 368
    :cond_8
    new-instance p0, Ljava/lang/RuntimeException;

    .line 369
    .line 370
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    .line 371
    .line 372
    .line 373
    move-result p1

    .line 374
    new-instance p2, Ljava/lang/StringBuilder;

    .line 375
    .line 376
    const-string p3, "glCreateProgram() failed. GLES20 error: "

    .line 377
    .line 378
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 379
    .line 380
    .line 381
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 382
    .line 383
    .line 384
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 385
    .line 386
    .line 387
    move-result-object p1

    .line 388
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 389
    .line 390
    .line 391
    throw p0
.end method
