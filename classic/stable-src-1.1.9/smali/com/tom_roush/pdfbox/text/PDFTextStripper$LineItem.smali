.class final Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/text/PDFTextStripper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LineItem"
.end annotation


# static fields
.field public static final b:Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;


# instance fields
.field public final a:Lcom/tom_roush/pdfbox/text/TextPosition;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;->b:Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;->a:Lcom/tom_roush/pdfbox/text/TextPosition;

    .line 6
    .line 7
    return-void
.end method

.method public constructor <init>(Lcom/tom_roush/pdfbox/text/TextPosition;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/tom_roush/pdfbox/text/PDFTextStripper$LineItem;->a:Lcom/tom_roush/pdfbox/text/TextPosition;

    return-void
.end method
