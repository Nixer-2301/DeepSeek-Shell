.class public abstract Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers$DefaultFontMapper;
    }
.end annotation


# static fields
.field public static a:Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;


# direct methods
.method public static a()Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;
    .locals 1

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers$DefaultFontMapper;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 6
    .line 7
    sput-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 8
    .line 9
    :cond_0
    sget-object v0, Lcom/tom_roush/pdfbox/pdmodel/font/FontMappers;->a:Lcom/tom_roush/pdfbox/pdmodel/font/FontMapper;

    .line 10
    .line 11
    return-object v0
.end method
