.class Lcom/tom_roush/fontbox/cff/CFFCIDFont$PrivateType1CharStringReader;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Lcom/tom_roush/fontbox/type1/Type1CharStringReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tom_roush/fontbox/cff/CFFCIDFont;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PrivateType1CharStringReader"
.end annotation


# instance fields
.field public final synthetic c:Lcom/tom_roush/fontbox/cff/CFFCIDFont;


# direct methods
.method public constructor <init>(Lcom/tom_roush/fontbox/cff/CFFCIDFont;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont$PrivateType1CharStringReader;->c:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;)Lcom/tom_roush/fontbox/cff/Type1CharString;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/tom_roush/fontbox/cff/CFFCIDFont$PrivateType1CharStringReader;->c:Lcom/tom_roush/fontbox/cff/CFFCIDFont;

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    invoke-virtual {p0, p1}, Lcom/tom_roush/fontbox/cff/CFFCIDFont;->f(I)Lcom/tom_roush/fontbox/cff/CIDKeyedType2CharString;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method
