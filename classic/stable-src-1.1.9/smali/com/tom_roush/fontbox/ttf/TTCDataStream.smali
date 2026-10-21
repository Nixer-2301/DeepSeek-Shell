.class Lcom/tom_roush/fontbox/ttf/TTCDataStream;
.super Lcom/tom_roush/fontbox/ttf/TTFDataStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# instance fields
.field public final c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/ttf/RAFDataStream;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b()J
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->b()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final c()Ljava/io/InputStream;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->c()Ljava/io/InputStream;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final close()V
    .locals 0

    .line 1
    return-void
.end method

.method public final d()J
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->d()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final o()J
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->o()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final p()S
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->p()S

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final read()I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->read()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final read([BII)I
    .locals 0

    .line 8
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    invoke-virtual {p0, p1, p2, p3}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->read([BII)I

    move-result p0

    return p0
.end method

.method public final seek(J)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->seek(J)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final w()I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/ttf/TTCDataStream;->c:Lcom/tom_roush/fontbox/ttf/TTFDataStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/tom_roush/fontbox/ttf/TTFDataStream;->w()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
