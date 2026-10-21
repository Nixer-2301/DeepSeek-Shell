.class public final Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;
.super Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping<",
        "Lcom/tom_roush/fontbox/ttf/OpenTypeFont;",
        ">;"
    }
.end annotation


# instance fields
.field public final c:Lcom/tom_roush/fontbox/FontBoxFont;


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/ttf/OpenTypeFont;Lcom/tom_roush/fontbox/FontBoxFont;Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p3}, Lcom/tom_roush/pdfbox/pdmodel/font/FontMapping;-><init>(Lcom/tom_roush/fontbox/FontBoxFont;Z)V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lcom/tom_roush/pdfbox/pdmodel/font/CIDFontMapping;->c:Lcom/tom_roush/fontbox/FontBoxFont;

    .line 5
    .line 6
    return-void
.end method
