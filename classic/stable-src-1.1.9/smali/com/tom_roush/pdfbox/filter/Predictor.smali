.class public abstract Lcom/tom_roush/pdfbox/filter/Predictor;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/pdfbox/filter/Predictor$PredictorOutputStream;
    }
.end annotation


# direct methods
.method public static a(Ljava/io/OutputStream;Lcom/tom_roush/pdfbox/cos/COSDictionary;)Ljava/io/OutputStream;
    .locals 9

    .line 1
    sget-object v0, Lcom/tom_roush/pdfbox/cos/COSName;->V3:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, -0x1

    .line 5
    invoke-virtual {p1, v0, v1, v2}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 6
    .line 7
    .line 8
    move-result v5

    .line 9
    const/4 v0, 0x1

    .line 10
    if-le v5, v0, :cond_0

    .line 11
    .line 12
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->E0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 13
    .line 14
    invoke-virtual {p1, v2, v1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    const/16 v3, 0x20

    .line 19
    .line 20
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    .line 21
    .line 22
    .line 23
    move-result v6

    .line 24
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->T:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 25
    .line 26
    const/16 v3, 0x8

    .line 27
    .line 28
    invoke-virtual {p1, v2, v1, v3}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 29
    .line 30
    .line 31
    move-result v7

    .line 32
    sget-object v2, Lcom/tom_roush/pdfbox/cos/COSName;->G0:Lcom/tom_roush/pdfbox/cos/COSName;

    .line 33
    .line 34
    invoke-virtual {p1, v2, v1, v0}, Lcom/tom_roush/pdfbox/cos/COSDictionary;->L(Lcom/tom_roush/pdfbox/cos/COSName;Lcom/tom_roush/pdfbox/cos/COSName;I)I

    .line 35
    .line 36
    .line 37
    move-result v8

    .line 38
    new-instance v3, Lcom/tom_roush/pdfbox/filter/Predictor$PredictorOutputStream;

    .line 39
    .line 40
    move-object v4, p0

    .line 41
    invoke-direct/range {v3 .. v8}, Lcom/tom_roush/pdfbox/filter/Predictor$PredictorOutputStream;-><init>(Ljava/io/OutputStream;IIII)V

    .line 42
    .line 43
    .line 44
    return-object v3

    .line 45
    :cond_0
    move-object v4, p0

    .line 46
    return-object v4
.end method
