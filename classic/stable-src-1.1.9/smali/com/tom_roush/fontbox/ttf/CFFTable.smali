.class public Lcom/tom_roush/fontbox/ttf/CFFTable;
.super Lcom/tom_roush/fontbox/ttf/TTFTable;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tom_roush/fontbox/ttf/CFFTable$CFFBytesource;
    }
.end annotation


# instance fields
.field public f:Lcom/tom_roush/fontbox/cff/CFFFont;


# virtual methods
.method public final a(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;Lcom/tom_roush/fontbox/ttf/TTFDataStream;)V
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/tom_roush/fontbox/ttf/TTFTable;->c:J

    .line 2
    .line 3
    long-to-int p1, v0

    .line 4
    invoke-virtual {p2, p1}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->g(I)[B

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    new-instance p2, Lcom/tom_roush/fontbox/cff/CFFParser;

    .line 9
    .line 10
    invoke-direct {p2}, Lcom/tom_roush/fontbox/cff/CFFParser;-><init>()V

    .line 11
    .line 12
    .line 13
    new-instance v0, Lcom/tom_roush/fontbox/ttf/CFFTable$CFFBytesource;

    .line 14
    .line 15
    iget-object v1, p0, Lcom/tom_roush/fontbox/ttf/TTFTable;->e:Lcom/tom_roush/fontbox/ttf/TrueTypeFont;

    .line 16
    .line 17
    invoke-direct {v0, v1}, Lcom/tom_roush/fontbox/ttf/CFFTable$CFFBytesource;-><init>(Lcom/tom_roush/fontbox/ttf/TrueTypeFont;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p2, p1, v0}, Lcom/tom_roush/fontbox/cff/CFFParser;->b([BLcom/tom_roush/fontbox/cff/CFFParser$ByteSource;)Ljava/util/ArrayList;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const/4 p2, 0x0

    .line 25
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    check-cast p1, Lcom/tom_roush/fontbox/cff/CFFFont;

    .line 30
    .line 31
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/CFFTable;->f:Lcom/tom_roush/fontbox/cff/CFFFont;

    .line 32
    .line 33
    const/4 p1, 0x1

    .line 34
    iput-boolean p1, p0, Lcom/tom_roush/fontbox/ttf/TTFTable;->d:Z

    .line 35
    .line 36
    return-void
.end method
