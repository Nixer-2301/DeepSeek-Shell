.class public final Lcom/tom_roush/pdfbox/io/MemoryUsageSetting;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lcom/tom_roush/pdfbox/io/MemoryUsageSetting;->a:Z

    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/tom_roush/pdfbox/io/MemoryUsageSetting;->a:Z

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const-string p0, "Main memory only with no size restriction"

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_0
    const-string p0, "Scratch file only with no size restriction"

    .line 9
    .line 10
    return-object p0
.end method
