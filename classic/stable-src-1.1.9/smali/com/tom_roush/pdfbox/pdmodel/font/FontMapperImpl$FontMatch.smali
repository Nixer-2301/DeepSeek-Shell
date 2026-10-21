.class Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FontMatch"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;",
        ">;"
    }
.end annotation


# instance fields
.field public c:D

.field public final j:Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;


# direct methods
.method public constructor <init>(Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->j:Lcom/tom_roush/pdfbox/pdmodel/font/FontInfo;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .locals 2

    .line 1
    check-cast p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;

    .line 2
    .line 3
    iget-wide v0, p1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 4
    .line 5
    iget-wide p0, p0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$FontMatch;->c:D

    .line 6
    .line 7
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method
