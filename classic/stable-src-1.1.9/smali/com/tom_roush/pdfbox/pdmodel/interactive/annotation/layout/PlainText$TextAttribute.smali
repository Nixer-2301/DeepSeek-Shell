.class Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$TextAttribute;
.super Ljava/text/AttributedCharacterIterator$Attribute;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextAttribute"
.end annotation


# static fields
.field public static final c:Ljava/text/AttributedCharacterIterator$Attribute;

.field private static final serialVersionUID:J = -0x2b8f8f68e29490bdL


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$TextAttribute;

    .line 2
    .line 3
    const-string v1, "width"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/text/AttributedCharacterIterator$Attribute;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/interactive/annotation/layout/PlainText$TextAttribute;->c:Ljava/text/AttributedCharacterIterator$Attribute;

    .line 9
    .line 10
    return-void
.end method
