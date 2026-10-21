.class public final Lzg;
.super Ljava/lang/Object;
.source "r8-map-id-db0c6a3388c2b9350ff2d54becdafde4d0ec3275fefae63584f70296a77d6840"

# interfaces
.implements Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;


# virtual methods
.method public final onPrimaryClipChanged()V
    .locals 0

    .line 1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0}, Lorg/mozilla/gecko/Clipboard;->c(Landroid/content/Context;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
