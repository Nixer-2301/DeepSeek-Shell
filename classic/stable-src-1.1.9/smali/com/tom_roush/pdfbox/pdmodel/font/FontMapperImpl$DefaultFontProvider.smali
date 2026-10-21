.class abstract Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$DefaultFontProvider;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultFontProvider"
.end annotation


# static fields
.field public static final a:Lcom/tom_roush/pdfbox/pdmodel/font/FontProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;

    .line 2
    .line 3
    sget-object v1, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;->e:Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/tom_roush/pdfbox/pdmodel/font/FileSystemFontProvider;-><init>(Lcom/tom_roush/pdfbox/pdmodel/font/FontCache;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl$DefaultFontProvider;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontProvider;

    .line 9
    .line 10
    return-void
.end method
