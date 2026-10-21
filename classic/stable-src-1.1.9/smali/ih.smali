.class public final Lih;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final d:Lih;


# instance fields
.field public final a:I

.field public final b:Z

.field public final c:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lih;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1, v1, v1}, Lih;-><init>(IIZ)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lih;->d:Lih;

    .line 8
    .line 9
    return-void
.end method

.method public synthetic constructor <init>(IIZ)V
    .locals 0

    .line 12
    iput-boolean p3, p0, Lih;->b:Z

    iput p1, p0, Lih;->a:I

    iput p2, p0, Lih;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    iput v0, p0, Lih;->a:I

    .line 6
    .line 7
    iput p1, p0, Lih;->c:I

    .line 8
    .line 9
    iput-boolean p2, p0, Lih;->b:Z

    .line 10
    .line 11
    return-void
.end method

.method public constructor <init>(IZI)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, Lih;->a:I

    .line 15
    iput-boolean p2, p0, Lih;->b:Z

    .line 16
    iput p3, p0, Lih;->c:I

    return-void
.end method
