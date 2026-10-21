.class Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LangSysRecord"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysTable;


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/GlyphSubstitutionTable$LangSysRecord;->a:Ljava/lang/String;

    .line 2
    .line 3
    const-string v0, "LangSysRecord[langSysTag="

    .line 4
    .line 5
    const-string v1, "]"

    .line 6
    .line 7
    invoke-static {v0, p0, v1}, Lyh;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method
