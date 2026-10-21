.class public final Lcom/tom_roush/pdfbox/cos/COSInputStream;
.super Ljava/io/FilterInputStream;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# static fields
.field public static final synthetic j:I


# instance fields
.field public final c:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Ljava/util/List;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lcom/tom_roush/pdfbox/cos/COSInputStream;->c:Ljava/util/List;

    .line 5
    .line 6
    return-void
.end method
