.class public final Lcom/tom_roush/pdfbox/filter/DecodeResult;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final c:Lcom/tom_roush/pdfbox/filter/DecodeResult;


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

.field public b:Lcom/tom_roush/pdfbox/pdmodel/graphics/color/PDJPXColorSpace;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 2
    .line 3
    new-instance v1, Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 4
    .line 5
    invoke-direct {v1}, Lcom/tom_roush/pdfbox/cos/COSDictionary;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/filter/DecodeResult;-><init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lcom/tom_roush/pdfbox/filter/DecodeResult;->c:Lcom/tom_roush/pdfbox/filter/DecodeResult;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/cos/COSDictionary;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/pdfbox/filter/DecodeResult;->a:Lcom/tom_roush/pdfbox/cos/COSDictionary;

    .line 5
    .line 6
    return-void
.end method
