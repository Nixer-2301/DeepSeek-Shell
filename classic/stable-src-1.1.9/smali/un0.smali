.class public abstract Lun0;
.super Ljava/lang/Object;


# instance fields
.field public a:Lrn0;

.field public final b:Ls3;

.field public final c:Ls3;

.field public final d:Ly71;


# direct methods
.method public constructor <init>(Ls3;Ls3;Ly71;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lun0;->b:Ls3;

    .line 5
    .line 6
    iput-object p2, p0, Lun0;->c:Ls3;

    .line 7
    .line 8
    iput-object p3, p0, Lun0;->d:Ly71;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(Lk9;)[B
    .locals 3

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lun0;->b(Lk9;)Lor1;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    iget-object p0, p0, Lor1;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lje;

    .line 8
    .line 9
    sget p1, Lle;->a:I

    .line 10
    .line 11
    invoke-static {p0}, Lec2;->a(Ljava/io/InputStream;)[B

    .line 12
    .line 13
    .line 14
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 15
    return-object p0

    .line 16
    :catch_0
    move-exception p0

    .line 17
    new-instance p1, Lge;

    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    new-instance v1, Ljava/lang/StringBuilder;

    .line 24
    .line 25
    const-string v2, "unable to parse internal stream: "

    .line 26
    .line 27
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-direct {p1, v0, p0}, Lge;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 38
    .line 39
    .line 40
    throw p1
.end method

.method public final b(Lk9;)Lor1;
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, Lun0;->c(Lk9;)Ly31;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lor1;

    .line 6
    .line 7
    iget-object p0, p0, Lun0;->d:Ly71;

    .line 8
    .line 9
    iget-object p0, p0, Ly71;->j:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lie;

    .line 12
    .line 13
    new-instance v1, Ljava/io/ByteArrayInputStream;

    .line 14
    .line 15
    iget-object p0, p0, Lie;->a:[B

    .line 16
    .line 17
    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p1, Ly31;->j:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Ly31;

    .line 23
    .line 24
    new-instance p1, Lqg;

    .line 25
    .line 26
    iget-object p0, p0, Ly31;->j:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p0, Ljavax/crypto/Cipher;

    .line 29
    .line 30
    invoke-direct {p1, v1, p0}, Lqg;-><init>(Ljava/io/ByteArrayInputStream;Ljavax/crypto/Cipher;)V

    .line 31
    .line 32
    .line 33
    const/4 p0, 0x4

    .line 34
    const/4 v1, 0x0

    .line 35
    invoke-direct {v0, p0, v1}, Lor1;-><init>(IZ)V

    .line 36
    .line 37
    .line 38
    new-instance p0, Lje;

    .line 39
    .line 40
    new-instance v1, Ljava/io/BufferedInputStream;

    .line 41
    .line 42
    const v2, 0x8000

    .line 43
    .line 44
    .line 45
    invoke-direct {v1, p1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 46
    .line 47
    .line 48
    invoke-direct {p0, v1}, Lje;-><init>(Ljava/io/BufferedInputStream;)V

    .line 49
    .line 50
    .line 51
    iput-object p0, v0, Lor1;->j:Ljava/lang/Object;

    .line 52
    .line 53
    return-object v0
.end method

.method public abstract c(Lk9;)Ly31;
.end method
