.class public final Lcq2;
.super Le0;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:Lof0;


# direct methods
.method public constructor <init>(Lof0;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, Le0;-><init>(I)V

    .line 3
    .line 4
    .line 5
    iput-object p1, p0, Lcq2;->c:Lof0;

    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 1
    check-cast p1, Lmg;

    .line 2
    .line 3
    invoke-virtual {p1}, Lmg;->b()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Lmy2;->a(Ljava/lang/String;)Ldy2;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    new-instance v1, Lmx0;

    .line 12
    .line 13
    iget-object p0, p0, Lcq2;->c:Lof0;

    .line 14
    .line 15
    invoke-virtual {p0}, Lof0;->b()Landroid/content/Context;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    sget-object v2, Ld00;->b:Ld00;

    .line 20
    .line 21
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    sget v2, Lh00;->c:I

    .line 25
    .line 26
    const/4 v2, 0x0

    .line 27
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    const-string v4, "com.google.android.gms"

    .line 32
    .line 33
    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 34
    .line 35
    .line 36
    move-result-object v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 37
    iget v2, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :catch_0
    const-string v3, "GooglePlayServicesUtil"

    .line 41
    .line 42
    const-string v4, "Google Play services is missing."

    .line 43
    .line 44
    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    :goto_0
    const v3, 0xc337960

    .line 48
    .line 49
    .line 50
    if-ge v2, v3, :cond_1

    .line 51
    .line 52
    invoke-virtual {p1}, Lmg;->a()Z

    .line 53
    .line 54
    .line 55
    move-result v2

    .line 56
    if-eqz v2, :cond_0

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_0
    new-instance v2, Lb8;

    .line 60
    .line 61
    invoke-direct {v2, p0}, Lb8;-><init>(Landroid/content/Context;)V

    .line 62
    .line 63
    .line 64
    goto :goto_2

    .line 65
    :cond_1
    :goto_1
    new-instance v2, Ldh;

    .line 66
    .line 67
    invoke-direct {v2, p0, p1, v0}, Ldh;-><init>(Landroid/content/Context;Lmg;Ldy2;)V

    .line 68
    .line 69
    .line 70
    :goto_2
    invoke-direct {v1, v0, v2, p1}, Lmx0;-><init>(Ldy2;Lcl2;Lmg;)V

    .line 71
    .line 72
    .line 73
    return-object v1
.end method
