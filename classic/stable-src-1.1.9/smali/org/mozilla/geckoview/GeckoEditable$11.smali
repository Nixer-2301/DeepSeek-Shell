.class Lorg/mozilla/geckoview/GeckoEditable$11;
.super Landroid/view/KeyEvent;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoEditable;->getCharKeyEvent(C)Landroid/view/KeyEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$c:C


# direct methods
.method public constructor <init>(JJIIIC)V
    .locals 0

    .line 1
    iput-char p8, p0, Lorg/mozilla/geckoview/GeckoEditable$11;->val$c:C

    .line 2
    .line 3
    invoke-direct/range {p0 .. p7}, Landroid/view/KeyEvent;-><init>(JJIII)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public getUnicodeChar()I
    .locals 0

    .line 1
    iget-char p0, p0, Lorg/mozilla/geckoview/GeckoEditable$11;->val$c:C

    .line 2
    .line 3
    return p0
.end method

.method public getUnicodeChar(I)I
    .locals 0

    .line 4
    iget-char p0, p0, Lorg/mozilla/geckoview/GeckoEditable$11;->val$c:C

    return p0
.end method
