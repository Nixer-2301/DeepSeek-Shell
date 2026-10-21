.class public final synthetic Lorg/mozilla/geckoview/k;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic c:Lorg/mozilla/geckoview/GeckoSession$Window;

.field public final synthetic j:I


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$Window;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lorg/mozilla/geckoview/k;->c:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 5
    .line 6
    iput p2, p0, Lorg/mozilla/geckoview/k;->j:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/mozilla/geckoview/k;->c:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 2
    .line 3
    iget p0, p0, Lorg/mozilla/geckoview/k;->j:I

    .line 4
    .line 5
    invoke-static {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->i(Lorg/mozilla/geckoview/GeckoSession$Window;I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
