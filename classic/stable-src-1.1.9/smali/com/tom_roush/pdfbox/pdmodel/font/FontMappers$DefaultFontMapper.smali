.class abstract Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers$DefaultFontMapper;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultFontMapper"
.end annotation


# static fields
.field public static final a:Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapperImpl;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers$DefaultFontMapper;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 7
    .line 8
    return-void
.end method
