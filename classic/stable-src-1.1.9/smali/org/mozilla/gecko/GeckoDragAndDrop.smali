.class public Lorg/mozilla/gecko/GeckoDragAndDrop;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;
    }
.end annotation


# static fields
.field public static final a:[Ljava/lang/String;

.field public static b:Landroid/content/ClipData;

.field public static c:F

.field public static d:F

.field public static e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const-string v0, "text/html"

    .line 2
    .line 3
    const-string v1, "text/plain"

    .line 4
    .line 5
    const-string v2, "application/x-moz-draganddrop"

    .line 6
    .line 7
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->a:[Ljava/lang/String;

    .line 12
    .line 13
    return-void
.end method

.method private static endDragSession()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    const/4 v0, 0x1

    .line 2
    sput-boolean v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->e:Z

    .line 3
    .line 4
    return-void
.end method

.method private static setDragData(Ljava/lang/CharSequence;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-string v1, "application/x-moz-draganddrop"

    .line 6
    .line 7
    const-string v2, "drag item"

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    new-instance p0, Landroid/content/ClipDescription;

    .line 12
    .line 13
    filled-new-array {v1}, [Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-direct {p0, v2, p1}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    new-instance p1, Landroid/content/ClipData$Item;

    .line 21
    .line 22
    const-string v0, ""

    .line 23
    .line 24
    invoke-direct {p1, v0}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    .line 25
    .line 26
    .line 27
    new-instance v0, Landroid/content/ClipData;

    .line 28
    .line 29
    invoke-direct {v0, p0, p1}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 30
    .line 31
    .line 32
    sput-object v0, Lorg/mozilla/gecko/GeckoDragAndDrop;->b:Landroid/content/ClipData;

    .line 33
    .line 34
    return-void

    .line 35
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    const-string v3, "text/plain"

    .line 40
    .line 41
    if-eqz v0, :cond_1

    .line 42
    .line 43
    new-instance p1, Landroid/content/ClipDescription;

    .line 44
    .line 45
    filled-new-array {v1, v3}, [Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-direct {p1, v2, v0}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    new-instance v0, Landroid/content/ClipData$Item;

    .line 53
    .line 54
    invoke-direct {v0, p0}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    .line 55
    .line 56
    .line 57
    new-instance p0, Landroid/content/ClipData;

    .line 58
    .line 59
    invoke-direct {p0, p1, v0}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 60
    .line 61
    .line 62
    sput-object p0, Lorg/mozilla/gecko/GeckoDragAndDrop;->b:Landroid/content/ClipData;

    .line 63
    .line 64
    return-void

    .line 65
    :cond_1
    new-instance v0, Landroid/content/ClipDescription;

    .line 66
    .line 67
    const-string v4, "text/html"

    .line 68
    .line 69
    filled-new-array {v1, v4, v3}, [Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    invoke-direct {v0, v2, v1}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    new-instance v1, Landroid/content/ClipData$Item;

    .line 77
    .line 78
    invoke-direct {v1, p0, p1}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    new-instance p0, Landroid/content/ClipData;

    .line 82
    .line 83
    invoke-direct {p0, v0, v1}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 84
    .line 85
    .line 86
    sput-object p0, Lorg/mozilla/gecko/GeckoDragAndDrop;->b:Landroid/content/ClipData;

    .line 87
    .line 88
    return-void
.end method
